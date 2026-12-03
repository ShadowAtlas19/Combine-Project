"""Draw readable bar charts without a web service or plotting server."""
from PIL import Image, ImageDraw, ImageFont


def font(size, bold=False):
    names = ["Arial Bold.ttf", "DejaVuSans-Bold.ttf"] if bold else ["Arial.ttf", "DejaVuSans.ttf"]
    for name in names:
        for path in (name, "/System/Library/Fonts/Supplemental/" + name):
            try:
                return ImageFont.truetype(path, size)
            except OSError:
                continue
    return ImageFont.load_default(size=size)


def bar_chart(title, subtitle, labels, values, format_value, scale=None):
    width = 920
    height = 115 + 45 * len(labels)
    image = Image.new("RGB", (width, height), "white")
    draw = ImageDraw.Draw(image)
    draw.text((21, 15), title, font=font(28, True), fill="#153b32")
    draw.text((22, 54), subtitle, font=font(17), fill="#50645a")
    start, end = 303, 780
    maximum = scale or max(values)
    for i, (label, value) in enumerate(zip(labels, values)):
        y = 86 + i * 45
        draw.text((22, y + 10), str(label), font=font(17), fill="#142720", anchor="lm")
        draw.rounded_rectangle((start, y, end, y + 22), radius=4, fill="#e3ebe4")
        x = start + (end - start) * value / maximum
        draw.rounded_rectangle((start, y, x, y + 22), radius=4,
                               fill="#276d55" if i == 0 else "#79a991")
        draw.text((894, y + 10), format_value(value), font=font(17, True), fill="#153b32", anchor="rm")
    return image
