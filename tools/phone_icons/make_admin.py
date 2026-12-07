"""Draws the admin panel's images (src/ALife.Altis/ui/admin/*.paa) for
ALife_fnc_adminPanel: rounded boxes and outlines, and the icons.
Everything is white on transparent; the game tints it (colorText /
ctrlSetTextColor).

Arma stretches a picture to its control, and a .paa has to be a power of 2
on each side, so each box is drawn at its on-screen shape (in 1080p
pixels, 4x supersampled) and then resized to a power-of-2 canvas: the game
stretches it back, so the corners come out round. Boxes whose height
changes (an open row) are drawn as a top and a bottom cap; the sides
between them are plain 1-pixel lines in the game.

    python tools/phone_icons/make_admin.py "G:/SteamLibrary/steamapps/common/Arma 3 Tools"

Sizes here match ALife_fnc_adminPanel's (PANEL_W, ROW_W ...).
"""
import os
import subprocess
import sys

from PIL import Image, ImageDraw

OUT = os.path.join(os.path.dirname(__file__), "..", "..", "src", "ALife.Altis", "ui", "admin")
SS = 4          # supersampling (per 1080p pixel)
LINE = 1.5      # outline width, 1080p pixels

# name: (width, height, radius, canvas) in 1080p pixels; canvas = the .paa size
PANEL = (360, 700, 16, (512, 1024))
ROW = (320, 32, 8, (1024, 128))
CAP = (320, 16, 8, (1024, 64))       # the top / bottom half of a row
FIELD = (296, 28, 6, (1024, 128))
SEARCH = (320, 32, 8, (1024, 128))
BUTTON = (140, 28, 6, (512, 128))
# The player window (ALife_fnc_admin: WIN_W / WIN_H ...).
WINDOW = (1240, 760, 16, (1024, 512))
CARD = (828, 200, 10, (1024, 256))     # the selected player's details
FORM = (828, 96, 10, (1024, 128))      # the picked action's inputs
CHIP = (158, 32, 8, (512, 128))        # an action button
LIST = (340, 572, 10, (256, 512))      # the player list


def rounded(w, h, r, outline):
    """A rounded box, filled or as an outline, at its real shape."""
    m = Image.new("L", (round(w * SS), round(h * SS)), 0)
    d = ImageDraw.Draw(m)
    box = [0, 0, w * SS - 1, h * SS - 1]
    if outline:
        d.rounded_rectangle(box, r * SS, outline=255, width=round(LINE * SS))
    else:
        d.rounded_rectangle(box, r * SS, fill=255)
    return m


def half(spec, outline, top):
    """The top or bottom half of a row-shaped box (h = 2 x the cap)."""
    w, h, r, canvas = spec
    m = rounded(w, h * 2, r, outline)
    return m.crop((0, 0, m.width, m.height // 2) if top else (0, m.height // 2, m.width, m.height)), canvas


def icon(draw_fn, size=64):
    m = Image.new("L", (size * SS, size * SS), 0)
    draw_fn(ImageDraw.Draw(m), size * SS)
    return m, (size, size)


def star(filled):
    import math

    def f(d, s):
        c = s / 2
        pts = []
        for i in range(10):
            a = math.radians(-90 + i * 36)
            rr = (s * 0.46) if i % 2 == 0 else (s * 0.19)
            pts.append((c + rr * math.cos(a), c + rr * math.sin(a) + s * 0.03))
        if filled:
            d.polygon(pts, fill=255)
        else:
            d.line(pts + [pts[0]], fill=255, width=round(s * 0.07), joint="curve")
    return icon(f)


def chevron(up):
    def f(d, s):
        y0, y1 = (s * 0.64, s * 0.36) if up else (s * 0.36, s * 0.64)
        d.line([(s * 0.22, y0), (s * 0.5, y1), (s * 0.78, y0)], fill=255, width=round(s * 0.09), joint="curve")
    return icon(f)


def magnifier():
    def f(d, s):
        w = round(s * 0.09)
        d.ellipse([s * 0.14, s * 0.14, s * 0.62, s * 0.62], outline=255, width=w)
        d.line([(s * 0.56, s * 0.56), (s * 0.86, s * 0.86)], fill=255, width=round(s * 0.11))
    return icon(f)


def cross():
    def f(d, s):
        w = round(s * 0.09)
        d.line([(s * 0.25, s * 0.25), (s * 0.75, s * 0.75)], fill=255, width=w)
        d.line([(s * 0.75, s * 0.25), (s * 0.25, s * 0.75)], fill=255, width=w)
    return icon(f)


def finish(mask, canvas):
    """White, with the mask as alpha, resized to the power-of-2 canvas."""
    mask = mask.resize(canvas, Image.LANCZOS)
    img = Image.new("RGBA", canvas, (255, 255, 255, 0))
    img.putalpha(mask)
    return img


def main():
    tools = sys.argv[1] if len(sys.argv) > 1 else None
    os.makedirs(OUT, exist_ok=True)
    png_dir = os.path.join(os.path.dirname(__file__), "png")
    os.makedirs(png_dir, exist_ok=True)

    def box(spec, outline):
        w, h, r, canvas = spec
        return rounded(w, h, r, outline), canvas

    images = {
        "panel_fill": box(PANEL, False),
        "panel_line": box(PANEL, True),
        "row_fill": box(ROW, False),
        "row_line": box(ROW, True),
        "cap_top_line": half(CAP, True, True),
        "cap_bottom_line": half(CAP, True, False),
        "cap_top_fill": half(CAP, False, True),
        "cap_bottom_fill": half(CAP, False, False),
        "field": box(FIELD, False),
        "search": box(SEARCH, False),
        "button": box(BUTTON, False),
        "window_fill": box(WINDOW, False),
        "window_line": box(WINDOW, True),
        "card": box(CARD, False),
        "form": box(FORM, False),
        "chip_fill": box(CHIP, False),
        "chip_line": box(CHIP, True),
        "list_line": box(LIST, True),
        "star_on": star(True),
        "star_off": star(False),
        "chevron_down": chevron(False),
        "chevron_up": chevron(True),
        "search_icon": magnifier(),
        "close": cross(),
    }
    for name, (mask, canvas) in images.items():
        png = os.path.join(png_dir, f"admin_{name}_ca.png")
        finish(mask, canvas).save(png)
        if tools:
            subprocess.run([os.path.join(tools, "ImageToPAA", "ImageToPAA.exe"), png,
                            os.path.join(OUT, f"{name}_ca.paa")], check=True, capture_output=True)
    print(f"drew {len(images)} images")


if __name__ == "__main__":
    main()
