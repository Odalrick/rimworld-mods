#!/usr/bin/env python3
"""Turn source art into the textures the game loads.

    cut-textures.py clean SOURCE DESTINATION
    cut-textures.py plain PIXELS SOURCE TARGET [SOURCE TARGET ...]
    cut-textures.py flattened PIXELS SOURCE TARGET [SOURCE TARGET ...]

`clean` prepares an image for art/: it crops to the drawn content and blanks
the colour stored under fully transparent pixels, which an export can leave
behind as a whole hidden sheet.

`plain` and `flattened` cut square textures. Every source named in one call is
placed on the same canvas size before scaling, so things drawn at one scale
keep their relative sizes; cut them in separate calls to let each fill its own
canvas.

`flattened` is for a drawing with more detail than the game's own art: it
removes small detail, reduces the colours and adds a dark outline around the
silhouette before scaling.

Needs Pillow.
"""

import argparse
import sys
from pathlib import Path

from PIL import Image, ImageFilter

# Alpha below this is treated as stray haze when finding the drawn content.
CONTENT_ALPHA = 8
# Share of the canvas that the longest content axis fills.
CANVAS_FILL = 0.94

# The flattening, in source pixels. Tuned by eye on rifles about 1500 pixels
# long, in game, beside vanilla's own weapons.
DETAIL_MEDIAN = 15
COLOURS = 5
OUTLINE_WIDTH = 10
OUTLINE_COLOUR = (24, 24, 26)
# Alpha at or above this is inside the silhouette that gets the outline.
SILHOUETTE_ALPHA = 128


def at_least(threshold: int) -> list[int]:
    """A lookup table for `Image.point`: 255 where the value reaches the threshold, else 0."""
    return [255 if value >= threshold else 0 for value in range(256)]


def clean(image: Image.Image) -> Image.Image:
    image = image.convert("RGBA")
    content = image.getchannel("A").point(at_least(CONTENT_ALPHA))
    box = content.getbbox()
    if box is None:
        raise SystemExit("nothing drawn: every pixel is transparent")
    image = image.crop(box)
    visible = image.getchannel("A").point(at_least(1))
    return Image.composite(image, Image.new("RGBA", image.size, (0, 0, 0, 0)), visible)


def flatten(image: Image.Image) -> Image.Image:
    padding = OUTLINE_WIDTH + 2
    padded = Image.new("RGBA", (image.width + 2 * padding, image.height + 2 * padding), (0, 0, 0, 0))
    padded.paste(image, (padding, padding))
    silhouette = padded.getchannel("A").point(at_least(SILHOUETTE_ALPHA))

    colour = Image.new("RGB", padded.size, OUTLINE_COLOUR)
    colour.paste(padded.convert("RGB"), mask=silhouette)
    colour = colour.filter(ImageFilter.MedianFilter(DETAIL_MEDIAN))
    # Maximum coverage keeps a light tone at this few colours; median cut
    # spends them all on the dark majority.
    colour = colour.quantize(
        COLOURS, method=Image.Quantize.MAXCOVERAGE, kmeans=4, dither=Image.Dither.NONE
    ).convert("RGB")

    outlined = silhouette.filter(ImageFilter.MaxFilter(2 * OUTLINE_WIDTH + 1)).filter(ImageFilter.GaussianBlur(1.2))
    result = Image.new("RGBA", padded.size, OUTLINE_COLOUR + (0,))
    result.paste(colour, mask=silhouette)
    result.putalpha(outlined)
    return result


def cut(contents: list[Image.Image], pixels: int) -> list[Image.Image]:
    side = round(max(max(content.size) for content in contents) / CANVAS_FILL)
    textures = []
    for content in contents:
        canvas = Image.new("RGBA", (side, side), (0, 0, 0, 0))
        canvas.paste(content, ((side - content.width) // 2, (side - content.height) // 2))
        # Scaled with the alpha premultiplied, so that the colour of
        # transparent pixels does not bleed into the edge.
        textures.append(canvas.convert("RGBa").resize((pixels, pixels), Image.Resampling.LANCZOS).convert("RGBA"))
    return textures


def save(image: Image.Image, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path, optimize=True, compress_level=9)


def path_argument(value: str) -> Path:
    return Path(value).expanduser()


def paired(paths: list[Path]) -> list[tuple[Path, Path]]:
    if len(paths) % 2:
        raise SystemExit("sources and targets come in pairs: SOURCE TARGET [SOURCE TARGET ...]")
    return list(zip(paths[0::2], paths[1::2]))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)

    clean_command = commands.add_parser("clean")
    clean_command.add_argument("source", type=path_argument)
    clean_command.add_argument("destination", type=path_argument)

    for name in ("plain", "flattened"):
        cut_command = commands.add_parser(name)
        cut_command.add_argument("pixels", type=int)
        cut_command.add_argument("paths", type=path_argument, nargs="+", metavar="SOURCE TARGET")

    arguments = parser.parse_args()

    if arguments.command == "clean":
        save(clean(Image.open(arguments.source)), arguments.destination)
        return

    pairs = paired(arguments.paths)
    contents = [clean(Image.open(source)) for source, _ in pairs]
    if arguments.command == "flattened":
        contents = [flatten(content) for content in contents]
    for texture, (_, target) in zip(cut(contents, arguments.pixels), pairs):
        save(texture, target)
        print(f"cut      {target}", file=sys.stderr)


if __name__ == "__main__":
    main()
