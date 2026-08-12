# Dog Lovers Coloring Book — Sales Page

Static sales page for the "Dog Lovers Coloring Book" ebook ($9). No build step — just HTML, CSS, and static assets.

## Preview locally

```bash
python -m http.server 8765
```

Then open http://localhost:8765/ in a browser.

## Updating the Hotmart checkout link

The live checkout link (`https://go.hotmart.com/W107125049H`) is wired into both CTA buttons in `index.html` (hero and pricing sections — search for `class="cta-button"` to find both). If the Hotmart product URL ever changes, replace both occurrences.

## Swap in different assets later

All product images/video live in `assets/`. To replace one:
1. Put the new file in `assets/`, using the same filename as the one it replaces (e.g. `cover.jpg`, `sample-3.jpg`, `hero-video.mp4`) — or update the matching `src="assets/..."` path in `index.html` if you use a new filename.
2. If it's a new photo/illustration, keep it under ~300 KB so the page stays fast. Run `python scripts/optimize_images.py` to see the exact current resize/quality settings used for the original assets (the `MAX_WIDTH` and `JPEG_QUALITY` constants at the top of that script) — check the script instead of relying on numbers here, since they may change over time.

## Deploy an update

```bash
git add -A
git commit -m "describe your change"
git push
```

GitHub Pages redeploys automatically a minute or two after every push to the published branch.
