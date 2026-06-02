# Festival CamPhish (Urdu + Happy Name Link)

Custom **Festival Wishing** template for [CamPhish](https://github.com/techchipnet/CamPhish): Urdu greeting page, green moon/star theme, `Happy {festival} Mubarak` text, share link path `/happy-your-festival`, and improved webcam capture (fixes black images).

## Requirements

- PHP, bash, CamPhish dependencies (see upstream CamPhish README)
- CamPhish cloned (e.g. via ALHacking menu option 3)

## Install

From this repo root:

```bash
git clone https://github.com/tahabaig-434/Camphish-.git
cd Camphish-
git clone https://github.com/techchipnet/CamPhish.git Tools/CamPhish
bash festival-camphish/install.sh
cd Tools/CamPhish
bash camphish.sh
```

Or point to your CamPhish path:

```bash
bash festival-camphish/install.sh /path/to/CamPhish
```

## Usage

1. Choose **Cloudflare Tunnel** (or Ngrok).
2. Choose template **01 — Festival Wishing**.
3. Enter festival name (e.g. `Eid ul Azha`).
4. Share the link shown: `https://....trycloudflare.com/happy-eid-ul-azha`

Rebuild pages after tunnel restarts:

```bash
cd Tools/CamPhish
bash rebuild_festival.sh "Eid ul Azha"
```

## Cloudflare link note

Free `trycloudflare.com` tunnels use a **random** subdomain. Only the path `/happy-{festival}` is based on your name. Custom subdomains like `happy-festival.trycloudflare.com` need your own domain on Cloudflare.

## Warning

For authorized security testing and education only. Do not use on people without permission.
