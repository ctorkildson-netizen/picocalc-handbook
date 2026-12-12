"""Make the EPUB cover from Chris's photo of the PicoCalc. Run once; the result is committed."""
from PIL import Image, ImageDraw, ImageFont

W, H = 1600, 2400
BG = (24, 26, 30)
cover = Image.new("RGB", (W, H), BG)
photo = Image.open("images/ch02/front.jpg").convert("RGB")
pw = 1200
photo = photo.resize((pw, int(photo.height * pw / photo.width)), Image.LANCZOS)
cover.paste(photo, ((W - pw) // 2, 640))

d = ImageDraw.Draw(cover)
bold = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
reg = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"

def centred(y, text, font, fill):
    w = d.textlength(text, font=font)
    d.text(((W - w) / 2, y), text, font=font, fill=fill)

centred(150, "The PicoCalc", ImageFont.truetype(bold, 150), (240, 240, 240))
centred(330, "Unofficial Handbook", ImageFont.truetype(bold, 110), (240, 240, 240))
centred(500, "From a box of parts to programs of your own", ImageFont.truetype(reg, 52), (190, 190, 190))
centred(H - 140, "Chris Torkildson and Claude", ImageFont.truetype(reg, 60), (220, 220, 220))
cover.save("images/cover.jpg", quality=88)
