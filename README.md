# GG.deals Price Watch for TRMNL

Follow game prices and historical lows on your ePaper display with the official GG.deals Prices API.

<a href="https://trmnl.com/recipes/584828"><img width="150" alt="Works with TRMNL" src="https://trmnl.com/images/brand/badges/light/works-with-trmnl/trmnl-badge-works-with-light.svg" /></a>

[View on TRMNL](https://trmnl.com/recipes/584828)

- Current retail and keyshop prices, with independent all-time lows.
- A black price badge indicates the current lowest price has reached the historical low.
- Each game with a GG.deals URL has a QR code linking to that page.
- Full shows up to four games and quadrant shows one. On OG, half horizontal shows two and half vertical shows three. Both half views show up to four on X.
- One hourly poll for the first four distinct, nonempty IDs; no server or extra dependency.

## Install privately

1. Generate a personal API key at [GG.deals](https://gg.deals/api/).
2. Download or clone this repository. Zip the **contents** of [TRMNL/src](TRMNL/src/), with `settings.yml` and the Liquid files at the archive root.
3. In TRMNL, go to **Plugins → Private Plugin → Import new** and select the ZIP.
4. Enter your own API key in the password field, up to four Steam App IDs (one per input), and a region. Save and refresh.

Never put your API key in source code or commit it to GitHub. It is supplied to GG.deals by TRMNL's polling request.

## Develop locally

Install [trmnlp](https://github.com/usetrmnl/trmnlp), set the `GG_DEALS_API_KEY` environment variable in your shell, and run:

```sh
cd TRMNL
trmnlp serve
```

Keep local preview logs private. Failed polls can include the request URL and API key. Templates use native Liquid and Framework 3.4.7. The displayed time is the render time, not the last update of GG.deals' database. Prices are strings from the API; unavailable prices are returned as null and displayed as an em dash. Zero is retained as a valid returned price.

## GitHub deployment

The [workflow](.github/workflows/publish.yml) deploys directly on plugin source changes pushed to `main` or manual runs on `main`. Run `trmnlp lint` and `trmnlp test` locally in `TRMNL/` before pushing changes. Tests use mock prices and decode the QR codes on OG and X; no API key is needed for either check.

For your own repository, create a dedicated [TRMNL account API key](https://trmnl.com/account/developer/edit) with **Content** capability only and restrict access to the intended plugin setting. Add it as the GitHub Actions secret `TRMNL_API_KEY`, and set the secret `TRMNL_PLUGIN_SETTING_ID` to the numeric ID of your existing plugin setting. Run the workflow manually on `main` to verify deployment, or push a change to the plugin templates. The ID is required so the workflow never creates a duplicate plugin.

## Credits and terms

Independent, original implementation inspired by the retired [GG.Deals recipe by Baszert](https://github.com/Baszert/trmnl-gg-deals), not affiliated with it or GG.deals. No markup was copied. Price data and game URLs are supplied by the [GG.deals Prices API](https://gg.deals/api/prices/) subject to its [personal, noncommercial API terms](https://gg.deals/api/). The [official menu SVG](https://gg.deals/images/logo/logo-black.svg) is referenced directly, following the [developer's guidance](https://forum.gg.deals/d/420/17); the logo and brand remain GG.deals' property. Do not imply endorsement or use the API commercially.

[License](LICENSE) applies to the original plugin code, not third-party data or trademarks.
