# chiaki-ng settings for a MacBook Air (M4)

A guide and ready-to-use settings for playing PS5 games on a fanless MacBook Air M4 with [chiaki-ng](https://github.com/streetpea/chiaki-ng), an open-source PlayStation Remote Play app.

## Why I made this

I wanted to play my PS5 from my MacBook Air with the sharpest, smoothest picture the laptop could give.
Sony's own PS Remote Play app works, but it keeps most of the quality settings to itself.
chiaki-ng gives you control over all of them. It took a lot of testing to find values that look great without the laptop running hot, so I saved them here.
With this repo you can get the same setup in one command, or tune it to your own Mac.

**How it works:** the PS5 runs the game. The Mac only receives a video stream, decodes it and draws it on screen.
So the Mac isn't running the game. The work it does is decoding the video (the M4 has dedicated hardware for that) and sharpening the picture to fit the screen.

## chiaki-ng compared with Sony's PS Remote Play app

| | Sony PS Remote Play | chiaki-ng with these settings |
|---|---|---|
| Source code | Closed | Open source, anyone can review it |
| Stream quality (bitrate) | Chosen by the app, no control | You set it: 39 Mbps here, for a much cleaner picture on home Wi-Fi |
| Video codec | Chosen by the app | H.265 (HEVC): more detail per Mbps, decoded in hardware by the M4 |
| Upscaling to the Retina screen | Basic scaling | High-quality libplacebo rendering: a sharp EWA Lanczos upscaler, debanding and contrast recovery |
| Frame pacing | Fixed | Vsync on for no tearing, and no frame blending for the lowest input delay |
| Recovery from lost packets | Automatic | Asks for a fresh keyframe immediately, so glitches clear faster |
| Controllers | PlayStation controllers | PlayStation controllers and many others |
| Fine-tuning | Resolution and frame rate only | Every setting below can be changed |

Both apps stream PS5 games at up to 1080p and 60 fps.
The difference is how clean that 1080p looks: more data per frame, a better codec and better upscaling to the laptop's 2560×1664 screen.

## The settings

### Stream (`settings/chiaki-settings.plist`)

| Setting | Value | Why |
|---|---|---|
| Resolution (local) | 1080p | The highest stream quality chiaki-ng offers for PS5 |
| Resolution (remote) | 1080p | Same quality away from home |
| Frame rate | 60 fps (default) | Smooth motion |
| Codec | H.265 (HEVC) | Better picture per Mbps. The M4 decodes it in hardware |
| Bitrate (local) | 39,000 kbps | High quality on a strong home connection |
| Bitrate (remote) | Automatic | Adapts to the connection |
| Vsync | On | No screen tearing |
| Frame mixer | None | Lowest input delay |
| Direct frame mapping | On | Less copying between decoder and renderer |
| Request a keyframe on lost packets | On | Recovers faster from glitches |

### Image processing (`settings/render-params.plist`)

| Setting | Value |
|---|---|
| Render preset | High quality, advanced spatial (the heaviest and sharpest) |
| Upscaler | EWA Lanczos 4 (sharpest), from 1080p to the display |
| Debanding | On |
| Color mapping | High quality |
| Peak detection | High quality, 99.995th percentile |
| Contrast recovery | 0.3 |
| Deinterlacing | Off |

## Apply these settings

First, download chiaki-ng from its [official releases page](https://github.com/streetpea/chiaki-ng/releases) and pair it with your PS5.

### Option 1: download the ZIP (no coding tools needed)

1. Download **[chiaki-ng-macbook-air-m4.zip](https://github.com/shahnawazaqureshi-dotcom/chiaki-ng-macbook-air-m4/releases/latest/download/chiaki-ng-macbook-air-m4.zip)** from the [latest release](https://github.com/shahnawazaqureshi-dotcom/chiaki-ng-macbook-air-m4/releases/latest).
2. Double-click the ZIP in your Downloads folder to unzip it.
3. Open the **Terminal** app and run:

   ```bash
   bash ~/Downloads/chiaki-ng-macbook-air-m4/restore.sh
   ```

4. Open chiaki-ng and start playing.

### Option 2: with git

```bash
git clone https://github.com/shahnawazaqureshi-dotcom/chiaki-ng-macbook-air-m4.git
cd chiaki-ng-macbook-air-m4
bash restore.sh
```

### Option 3: by hand

Don't want to run a script? Open chiaki-ng's settings and copy the values from the tables above.

The script quits chiaki-ng, backs up your current settings to `~/Library/Application Support/Chiaki/`, and writes only the values listed above.
Your console pairing and PSN sign-in aren't touched.

## Keeping your laptop and accounts safe

- **This repo holds no secrets.** No PSN account ID, password or tokens, no Remote Play keys, and no console PIN, MAC address, IP address or Wi-Fi name.
- **chiaki-ng never stores your PSN password.** It keeps sign-in tokens and pairing keys locally in `~/Library/Preferences/com.chiaki.Chiaki.plist`.
  **Never share or upload that file.** Share settings the way this repo does: copy only the setting values.
- **Read `restore.sh` before you run it.** It's about 20 lines, and it only reads the two files in `settings/` and writes those values with macOS's `defaults` command. It downloads nothing and needs no admin password.
- **Install chiaki-ng only from its official GitHub releases.** Copies from elsewhere may be modified.
- **On your home network,** the video goes straight from the PS5 to the Mac and never leaves your network.
- **If you think your tokens leaked,** sign out of PSN in chiaki-ng, change your PSN password, then unpair the Mac on the PS5 and pair it again.

## Tune it: smoother play or less load on the Mac

The defaults above favor picture quality. If the Mac gets warm, the battery drains fast, or the stream stutters, change these one at a time, from the top.

| Goal | Change | Effect |
|---|---|---|
| Less load on the GPU | Render preset → `high_quality_spatial`, `high_quality`, `default` or `fast` (lightest) | The biggest saving. `default` still looks good on a 13" screen |
| Less load on the GPU | Debanding → off | Small saving. Banding only shows in dark gradients |
| Less load on the GPU | Upscaler → `ewa_lanczossharp` or `lanczos` | Slightly softer, lighter |
| Smoother over weak Wi-Fi or a phone hotspot | Bitrate → 15,000–20,000 kbps, or 5,000–10,000 on a hotspot | Fewer stutters, softer picture |
| Smoother over weak Wi-Fi | Resolution → 720p | Much less data. Fine for fast games |
| Longer battery life | Turn on Low Power Mode (System Settings → Battery) | The Mac runs cooler and lasts longer |
| Lower input delay | Keep the frame mixer on `none`, and connect the PS5 by Ethernet | Ethernet is the biggest network upgrade |
| Fewer drops on Wi-Fi | Use 5 GHz Wi-Fi and sit near the router | More stable stream |

### Change settings in the app

Open chiaki-ng → **Settings**. Resolution, bitrate and codec are with the video and streaming settings. Render preset, upscaler and debanding are with the renderer (placebo) settings. The exact names can vary between chiaki-ng versions.

### Or change them from the Terminal

Quit chiaki-ng first. For example, a lighter profile for battery:

```bash
defaults write com.chiaki.Chiaki settings.placebo_preset -string default
```

```bash
defaults write com.chiaki.Chiaki settings.bitrate_local_ps5 -int 20000
```

```bash
defaults write com.chiaki.pl_render_params placebo_settings.deband -string no
```

To go back to the full-quality setup at any time, run `bash restore.sh` again.

## What's in this repo

| File | What it is |
|---|---|
| `settings/chiaki-settings.plist` | Stream settings |
| `settings/render-params.plist` | Image-processing settings |
| `restore.sh` | Applies both files on a Mac |
| `LICENSE` | MIT: free to use, share and change |

## Help others find it

If this helped you, give the repo a ⭐ so more people find it. Have settings that work better on your Mac? Open an issue and share them.
