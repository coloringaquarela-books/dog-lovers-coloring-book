from pathlib import Path
from PIL import Image

SOURCE_DIR = Path(__file__).resolve().parents[2] / "Dog Lovers Publi"
DEST_DIR = Path(__file__).resolve().parents[1] / "assets"
MAX_WIDTH = 1600
JPEG_QUALITY = 82

FILES = {
    "Capa.png": "cover.jpg",
    "Amostra 1.png": "sample-1.jpg",
    "Amostra 2.png": "sample-2.jpg",
    "Amostra 3.png": "sample-3.jpg",
    "Amostra 4.png": "sample-4.jpg",
    "Amostra 5.png": "sample-5.jpg",
    "Amostra 6.png": "sample-6.jpg",
    "Amostra 7.png": "sample-7.jpg",
}


def optimize() -> None:
    DEST_DIR.mkdir(parents=True, exist_ok=True)
    for src_name, dest_name in FILES.items():
        src_path = SOURCE_DIR / src_name
        image = Image.open(src_path).convert("RGB")
        if image.width > MAX_WIDTH:
            ratio = MAX_WIDTH / image.width
            image = image.resize((MAX_WIDTH, int(image.height * ratio)), Image.LANCZOS)
        dest_path = DEST_DIR / dest_name
        image.save(dest_path, "JPEG", quality=JPEG_QUALITY, optimize=True)
        size_kb = dest_path.stat().st_size // 1024
        print(f"{src_name} -> {dest_name}: {size_kb} KB")


if __name__ == "__main__":
    optimize()
