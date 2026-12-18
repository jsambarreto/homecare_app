from pathlib import Path
from PIL import Image

EXTS = {".png", ".jpg", ".jpeg", ".webp"}
pasta = Path("assets/icon")

if not pasta.exists():
    raise SystemExit(f"A pasta '{pasta.resolve()}' não existe.")


def encontrar(prefixo: str) -> Path:
    candidatos = [
        f
        for f in sorted(pasta.iterdir())
        if f.is_file()
        and f.suffix.lower() in EXTS
        and f.name.lower().startswith(prefixo)
    ]
    if not candidatos:
        encontrados = [f.name for f in sorted(pasta.iterdir()) if f.is_file()]
        raise SystemExit(
            f"Nenhum arquivo '{prefixo}.*' encontrado em '{pasta.resolve()}'.\n"
            f"Arquivos atuais na pasta: {encontrados or '(pasta vazia)'}"
        )
    return candidatos[0]


bg_path = encontrar("background")
fg_path = encontrar("foreground")

print(f"Usando fundo:   {bg_path.name}")
print(f"Usando símbolo: {fg_path.name}")

with Image.open(bg_path) as im:
    bg = im.convert("RGB").resize((1024, 1024), Image.Resampling.LANCZOS)

with Image.open(fg_path) as im:
    fg = im.convert("RGBA").resize((1024, 1024), Image.Resampling.LANCZOS)

r, g, b, a = fg.split()
fg_limpo = Image.merge("RGBA", (r, g, b, a.point(lambda x: 0 if x < 25 else x)))
bbox = fg_limpo.getbbox()
if bbox is None:
    raise SystemExit(f"'{fg_path.name}' parece totalmente transparente.")
simbolo = fg_limpo.crop(bbox)


def centralizar_com_alvo(img: Image.Image, lado_maior_px: int) -> Image.Image:
    canvas = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    escala = lado_maior_px / max(img.width, img.height)
    nw, nh = round(img.width * escala), round(img.height * escala)
    redim = img.resize((nw, nh), Image.Resampling.LANCZOS)
    canvas.paste(redim, ((1024 - nw) // 2, (1024 - nh) // 2))
    return canvas


bg.save(pasta / "background.png")
centralizar_com_alvo(simbolo, 552).save(pasta / "foreground.png")
Image.alpha_composite(
    bg.convert("RGBA"),
    centralizar_com_alvo(simbolo, 663),
).convert("RGB").save(pasta / "app_icon.png")

if bg_path.resolve() != (pasta / "background.png").resolve():
    print(f"Convertido: '{bg_path.name}' -> 'background.png' (pode apagar o original depois).")
if fg_path.resolve() != (pasta / "foreground.png").resolve():
    print(f"Convertido: '{fg_path.name}' -> 'foreground.png' (pode apagar o original depois).")

print("Arquivos prontos em assets/icon/: background.png, foreground.png e app_icon.png")