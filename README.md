# Utility to me

<p align="center">
  <img src="Support/AppIcon-1024.png" width="160" alt="Utility to me app icon">
</p>

<p align="center"><strong>One download. Pick the tool you need.</strong></p>

A native macOS app that brings the to-me tools together. Open it, choose a tool, and the tool opens as its own app.

| Tool | What it does | Included version |
|---|---|---|
| [Paper to me](https://github.com/Hank1210/paper-to-me) | Scan paper and file it as PDF | 1.2.0 |
| [PDF to me](https://github.com/Hank1210/pdf-to-me) | Edit, arrange and merge PDFs | 1.6.0 |
| [Pic to me](https://github.com/Hank1210/pic-to-me) | Crop, resize and rename images | 1.3.0 |
| [Conv to me](https://github.com/Hank1210/conv-to-me) | Convert files to other formats | 1.2.0 |
| [MD to me](https://github.com/Hank1210/md-to-me) | Turn files into Markdown and Markdown into Word | 1.0.0 |

Every tool is also available on its own. The included copies are the unchanged releases from the tools' GitHub pages.

## Good to know

- **Already have a tool installed?** Utility to me opens the newer version. If both are the same, it opens the one in
  your Applications folder. In Settings you can choose to always open the included tools.
- **Shared settings.** An included tool and the same tool installed separately use the same settings.
- **Keyboard:** ⌘1 to ⌘5 open the tools.
- **Languages:** English and German. The app follows the language of your Mac, or you choose one in Settings (⌘,). Each
  tool has its own language setting.

## Installation

Requires a Mac with Apple silicon and macOS 14 or later. See
[Installing Utility to me Community](COMMUNITY_INSTALLATION_EN.md) ([Deutsch](COMMUNITY_INSTALLATION.md)).

## Privacy

Utility to me itself does not connect to the internet. Each tool has its own rules; see [PRIVACY.md](PRIVACY.md).

## Building from source

```sh
swift test
./build-app.sh
open "build/Utility to me.app"
```

The build script downloads the releases listed in `Support/tools.txt` and checks their SHA-256 checksums. To include a
newer version, change its line there and the table above.

## License

The code is available under the [MIT License](LICENSE). The to-me logo and the app icons are not covered by it. The
included tools come with their own licenses and third-party notices, which you can find in their repositories.
