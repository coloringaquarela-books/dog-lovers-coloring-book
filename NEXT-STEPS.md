# Next Steps: Hotmart + Facebook/Instagram

These steps can only be done by you directly (they require your identity/bank details or your own social accounts).

## 1. Hotmart: create your account and product

1. Go to https://hotmart.com and sign up as a seller (choose your country).
2. Complete identity verification (required before you can receive payouts).
3. In the Hotmart dashboard, click **Products → Add Product → E-book/Digital Product**.
4. Upload the ebook PDF, set the title ("Dog Lovers Coloring Book"), set the price to **$9 USD**, and set the currency/market to reach English-speaking countries.
5. Publish the product. Hotmart will give you a **checkout link** (looks like `https://pay.hotmart.com/XXXXXXXX`).
6. Paste that link into `index.html`, replacing both occurrences of `HOTMART_CHECKOUT_URL_HERE` (see this project's README).
7. Commit and push the change so the live page updates.

## 2. Facebook & Instagram: create your presence

1. Create a Facebook Page for the product (Business, not personal profile) — this is required before you can run ads or link an Instagram Business account.
2. Create/convert an Instagram account to a **Business** account and link it to the Facebook Page.
3. Post 2–3 pieces of content first (sample colored pages, the transformation video) before spending on ads, so the profile isn't empty when people click through.
4. When ready to run paid traffic: set up Meta Ads Manager, install/verify the Meta Pixel on the sales page (needed to track conversions back from clicks), and create a Traffic or Sales campaign pointing at your GitHub Pages URL.

## 3. Order of operations

Do them in this order: **Hotmart product → real checkout link live on the page → Facebook Page + Instagram Business account → first organic posts → paid ads.**

## Before running paid ads

`assets/hero-video.mp4` is currently ~3.1MB, which slows down mobile page loads. Before spending on ads, re-encode it to roughly 720p / ~1Mbps (e.g. with HandBrake or `ffmpeg`) to get it under ~1MB. This wasn't done as part of the page build since no video tooling was available in that environment.
