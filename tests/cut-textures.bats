#!/usr/bin/env bats

setup() {
    REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
    SCRIPT="$REPO_ROOT/bin/cut-textures.py"
    FIXTURE="$(mktemp -d)"
}

teardown() {
    rm -rf "$FIXTURE"
}

# Draw a fixture: an opaque grey bar of the given size, off-centre on a larger
# canvas whose transparent pixels all carry a hidden bright colour. The bar has
# a transparent notch in it, so that some of that hidden colour survives a crop.
bar() {
    python3 -I - "$1" "$2" "$3" <<'EOF'
import sys
from PIL import Image

path, width, height = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
image = Image.new("RGBA", (width + 90, height + 70), (250, 40, 200, 0))
image.paste((120, 120, 120, 255), (30, 20, 30 + width, 20 + height))
image.paste((250, 40, 200, 0), (30 + width // 2, 20, 40 + width // 2, 30))
image.save(path)
EOF
}

# Draw a sheet: opaque grey bars at the given "left top width height" boxes on
# a 400 by 300 canvas whose transparent pixels carry a hidden bright colour.
sheet() {
    python3 -I - "$@" <<'EOF'
import sys
from PIL import Image

image = Image.new("RGBA", (400, 300), (250, 40, 200, 0))
for box in sys.argv[2:]:
    left, top, width, height = (int(value) for value in box.split())
    image.paste((120, 120, 120, 255), (left, top, left + width, top + height))
image.save(sys.argv[1])
EOF
}

# Print facts about an image, one "name value" pair per line.
facts() {
    python3 -I - "$1" <<'EOF'
import sys
from PIL import Image

image = Image.open(sys.argv[1]).convert("RGBA")
data = image.tobytes()
pixels = [tuple(data[index:index + 4]) for index in range(0, len(data), 4)]
box = image.getchannel("A").point([255 if value >= 128 else 0 for value in range(256)]).getbbox()
hidden = sum(1 for red, green, blue, opacity in pixels if opacity == 0 and (red, green, blue) != (0, 0, 0))
print("size", *image.size)
print("opaque_width", box[2] - box[0])
print("opaque_height", box[3] - box[1])
print("hidden_colour_pixels", hidden)
print("colours", len({pixel[:3] for pixel in pixels}))
print("darkest_visible", min(min(pixel[:3]) for pixel in pixels if pixel[3] >= 64))
EOF
}

fact() {
    facts "$1" | sed -n "s/^$2 //p"
}

@test "the fixture hides colour under its transparency" {
    # Without this, "clean leaves no hidden colour" would pass on a fixture
    # that never had any.
    bar "$FIXTURE/bar.png" 200 40
    [ "$(fact "$FIXTURE/bar.png" hidden_colour_pixels)" -gt 0 ]
    [ "$(fact "$FIXTURE/bar.png" size)" = "290 110" ]
}

@test "clean crops to the drawing and blanks the hidden colour" {
    bar "$FIXTURE/bar.png" 200 40
    run "$SCRIPT" clean "$FIXTURE/bar.png" "$FIXTURE/clean.png"
    [ "$status" -eq 0 ]
    [ "$(fact "$FIXTURE/clean.png" size)" = "200 40" ]
    [ "$(fact "$FIXTURE/clean.png" hidden_colour_pixels)" = "0" ]
}

@test "plain cuts a square texture of the size asked for" {
    bar "$FIXTURE/bar.png" 200 40
    run "$SCRIPT" plain 64 "$FIXTURE/bar.png" "$FIXTURE/out/bar.png"
    [ "$status" -eq 0 ]
    [ "$(fact "$FIXTURE/out/bar.png" size)" = "64 64" ]
    # The bar fills 94 % of the canvas: 60 of 64 pixels.
    [ "$(fact "$FIXTURE/out/bar.png" opaque_width)" = "60" ]
    # A half-transparent edge pixel is still the bar's grey, 120. Scaling
    # without premultiplying the alpha mixes in the transparent black.
    [ "$(fact "$FIXTURE/out/bar.png" darkest_visible)" -ge 110 ]
}

@test "sources cut in one call keep their relative sizes" {
    bar "$FIXTURE/long.png" 200 40
    bar "$FIXTURE/short.png" 100 40
    run "$SCRIPT" plain 64 "$FIXTURE/long.png" "$FIXTURE/out/long.png" "$FIXTURE/short.png" "$FIXTURE/out/short.png"
    [ "$status" -eq 0 ]
    [ "$(fact "$FIXTURE/out/long.png" opaque_width)" = "60" ]
    [ "$(fact "$FIXTURE/out/short.png" opaque_width)" = "30" ]

    # Cut alone, the short one fills its own canvas instead.
    run "$SCRIPT" plain 64 "$FIXTURE/short.png" "$FIXTURE/out/alone.png"
    [ "$(fact "$FIXTURE/out/alone.png" opaque_width)" = "60" ]
}

@test "flattened adds an outline around the silhouette" {
    bar "$FIXTURE/bar.png" 200 40
    "$SCRIPT" plain 256 "$FIXTURE/bar.png" "$FIXTURE/out/plain.png"
    run "$SCRIPT" flattened 256 "$FIXTURE/bar.png" "$FIXTURE/out/flattened.png"
    [ "$status" -eq 0 ]
    [ "$(fact "$FIXTURE/out/flattened.png" size)" = "256 256" ]
    # The outline thickens the bar; the plain cut is 48 pixels tall.
    [ "$(fact "$FIXTURE/out/plain.png" opaque_height)" = "48" ]
    [ "$(fact "$FIXTURE/out/flattened.png" opaque_height)" -gt 60 ]
    # Grey fill plus the dark outline, where the plain cut has the fill alone.
    [ "$(fact "$FIXTURE/out/plain.png" colours)" -lt "$(fact "$FIXTURE/out/flattened.png" colours)" ]
}

@test "an odd number of paths is refused" {
    bar "$FIXTURE/bar.png" 200 40
    run "$SCRIPT" plain 64 "$FIXTURE/bar.png"
    [ "$status" -ne 0 ]
    [[ "$output" == *"come in pairs"* ]]
}

@test "split cuts a sheet into its drawings, in reading order" {
    # Two rows of two. The second row's left bar starts further left than the
    # first row's, so sorting by position alone would not give reading order.
    sheet "$FIXTURE/sheet.png" "40 30 100 20" "220 20 150 40" "20 150 60 30" "200 160 120 50"
    run "$SCRIPT" split "$FIXTURE/sheet.png" "$FIXTURE/a.png" "$FIXTURE/b.png" "$FIXTURE/c.png" "$FIXTURE/d.png"
    [ "$status" -eq 0 ]
    [ "$(fact "$FIXTURE/a.png" size)" = "100 20" ]
    [ "$(fact "$FIXTURE/b.png" size)" = "150 40" ]
    [ "$(fact "$FIXTURE/c.png" size)" = "60 30" ]
    [ "$(fact "$FIXTURE/d.png" size)" = "120 50" ]
    # Each drawing is cleaned on the way out.
    [ "$(fact "$FIXTURE/a.png" hidden_colour_pixels)" = "0" ]
}

@test "split keeps parts of one drawing together across a narrow gap" {
    # Two bars six pixels apart are one drawing with a gap in it; the third is
    # far enough away to be another.
    sheet "$FIXTURE/sheet.png" "20 40 80 30" "106 40 50 30" "260 40 70 30"
    run "$SCRIPT" split "$FIXTURE/sheet.png" "$FIXTURE/a.png" "$FIXTURE/b.png"
    [ "$status" -eq 0 ]
    [ "$(fact "$FIXTURE/a.png" size)" = "136 30" ]
    [ "$(fact "$FIXTURE/b.png" size)" = "70 30" ]
}

@test "split refuses a destination count that does not match the drawings" {
    sheet "$FIXTURE/sheet.png" "40 30 100 20" "220 20 150 40"
    run "$SCRIPT" split "$FIXTURE/sheet.png" "$FIXTURE/a.png"
    [ "$status" -ne 0 ]
    [[ "$output" == *"2 drawings"* ]]
    [ ! -e "$FIXTURE/a.png" ]
}
