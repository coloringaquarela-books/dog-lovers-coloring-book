# Next Steps: Hotmart + Facebook/Instagram

These steps can only be done by you directly (they require your identity/bank details or your own social accounts).

## 1. Hotmart: create your account and product — ✅ done

Checkout link `https://go.hotmart.com/W107125049H` is live on both CTA buttons.

1. Go to https://hotmart.com and sign up as a seller (choose your country).
2. Complete identity verification (required before you can receive payouts).
3. In the Hotmart dashboard, click **Products → Add Product → E-book/Digital Product**.
4. Upload the ebook PDF, set the title ("Dog Lovers Coloring Book"), set the price to **$9 USD**, and set the currency/market to reach English-speaking countries.
5. Publish the product to get a checkout link, then update it on the page (see README's "Updating the Hotmart checkout link").

## 2. Facebook & Instagram: create your presence

1. Create a Facebook Page for the product (Business, not personal profile) — this is required before you can run ads or link an Instagram Business account.
2. Create/convert an Instagram account to a **Business** account and link it to the Facebook Page.
3. Post 2–3 pieces of content first (sample colored pages, the transformation video) before spending on ads, so the profile isn't empty when people click through.
4. Set up Meta Ads Manager and create a Sales campaign pointing at your GitHub Pages URL.

## Meta Pixel status

- ✅ **Site-side tracking — done.** Pixel `937237816087199` is live on the sales page: fires `PageView` on every visit, and `InitiateCheckout` when either "Get It Now" button is clicked (before the visitor leaves for Hotmart).
- ⬜ **Purchase event — still needed, on the Hotmart side.** The actual payment happens on Hotmart's checkout, not this page, so this page's Pixel can never see a completed sale. In the Hotmart dashboard, go to **Products → your product → Tracking Tools / Pixels** and paste in the same Pixel ID (`937237816087199`) so Hotmart fires the `Purchase` event back to Meta when someone pays. Without this step, Meta Ads can optimize for clicks but not for actual buyers.
- Verify both are firing correctly with the **Meta Pixel Helper** browser extension (visit the live page, click "Get It Now", confirm `PageView` and `InitiateCheckout` show up), and later confirm `Purchase` appears in Events Manager after a real transaction.

## 3. Order of operations

Do them in this order: **Hotmart product → real checkout link live on the page → Facebook Page + Instagram Business account → first organic posts → paid ads.**

## Before running paid ads

`assets/hero-video.mp4` is currently ~3.1MB, which slows down mobile page loads. Before spending on ads, re-encode it to roughly 720p / ~1Mbps (e.g. with HandBrake or `ffmpeg`) to get it under ~1MB. This wasn't done as part of the page build since no video tooling was available in that environment.
