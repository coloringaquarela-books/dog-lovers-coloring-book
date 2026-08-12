# Dog Lovers Coloring Book — Sales Page

Static sales page for the "Dog Lovers Coloring Book" ebook ($9). No build step — just HTML, CSS, and static assets.

## Preview locally

```bash
python -m http.server 8765
```

Then open http://localhost:8765/ in a browser.

## Set the real Hotmart checkout link

Once your Hotmart product exists and you have a checkout URL, open `index.html` and replace **every** occurrence of:

```
HOTMART_CHECKOUT_URL_HERE
```

with your real checkout link (there are 2 occurrences — one in the hero, one in the pricing section). Search for the exact string `HOTMART_CHECKOUT_URL_HERE` to find both.

## Swap in different assets later

All product images/video live in `assets/`. To replace one:
1. Put the new file in `assets/`, using the same filename as the one it replaces (e.g. `cover.jpg`, `sample-3.jpg`, `hero-video.mp4`) — or update the matching `src="assets/..."` path in `index.html` if you use a new filename.
2. If it's a new photo/illustration, keep it under ~300 KB (resize to max ~1600px wide, JPEG quality ~80) so the page stays fast — `scripts/optimize_images.py` shows the pattern used for the original assets.

## Deploy an update

```bash
git add -A
git commit -m "describe your change"
git push
```

GitHub Pages redeploys automatically a minute or two after every push to the published branch.
