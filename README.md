# chiaki-ng settings for a MacBook Air (M4)

My [chiaki-ng](https://github.com/streetpea/chiaki-ng) settings for PS5 Remote Play on a fanless MacBook Air M4 (16 GB, 2560×1664 Liquid Retina display).
They're tuned for the best picture on a strong home Wi-Fi connection.

## The settings

### Stream (`settings/chiaki-settings.plist`)

| Setting | Value | Why |
|---|---|---|
| Resolution (local) | 1080p | The highest PS5 stream quality that holds steady on home Wi-Fi |
| Resolution (remote) | 1080p | Same quality away from home |
| Frame rate | 60 fps (default) | Smooth motion |
| Codec | H.265 (HEVC) | Better picture per Mbps. The M4 decodes it in hardware |
| Bitrate (local) | 39,000 kbps | High quality on a strong local connection |
| Bitrate (remote) | Automatic | Adapts to the connection |
| Vsync | On | No screen tearing |
| Frame mixer | None | Lowest input delay |
| Direct frame mapping | On | Less copying between decoder and renderer |
| Request a keyframe on lost packets | On | Recovers faster from glitches |

### Image processing (`settings/render-params.plist`)

| Setting | Value |
|---|---|
| Render preset | High quality, advanced spatial |
| Upscaler | EWA Lanczos 4 (sharpest), from 1080p to the display |
| Debanding | On |
| Color mapping | High quality |
| Peak detection | High quality, 99.995th percentile |
| Contrast recovery | 0.3 |
| Deinterlacing | Off |

## Apply these settings on a Mac

1. Install chiaki-ng and pair it with your PS5 first.
2. Run:

   ```bash
   git clone https://github.com/shahnawazaqureshi-dotcom/chiaki-ng-macbook-air-m4.git
   cd chiaki-ng-macbook-air-m4
   ./restore.sh
   ```

The script quits chiaki-ng, backs up your current settings to `~/Library/Application Support/Chiaki/`, and writes only the values listed above.
Your console pairing and PSN sign-in aren't touched.

## Tips

- **On battery or a phone hotspot:** lower the bitrate to 5,000–10,000 kbps and pick a lighter render preset. The advanced-spatial preset is the heaviest load on the Mac.
- **The first few seconds after a change may stutter** while the GPU shaders are rebuilt.

## What's not in this repo

No PSN account ID or tokens, no Remote Play keys, no console PIN, MAC address or IP, and no Wi-Fi network names.
