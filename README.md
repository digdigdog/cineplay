# Cineplay

**A cross-platform Flutter video player built for desktop, mobile, and web.**

[![CI](https://github.com/iebb/cineplay/actions/workflows/ci.yml/badge.svg)](https://github.com/iebb/cineplay/actions/workflows/ci.yml)

Cineplay gives Flutter apps a fast, accessible, zero-Material/Cupertino video player core with replaceable chrome, chapter markers, scrub preview caching, keyboard-first desktop ergonomics, independent multi-window playback, platform playback through `video_player`, and native Picture-in-Picture.

---

## Packages

| Package | Purpose | Path |
| --- | --- | --- |
| **`cineplay`** | Core video player widget, timeline slider with chapter markers, LRU scrub thumbnail cache, keyboard shortcuts, and independent desktop windows. Pure Flutter (`flutter/widgets.dart` only). | [`packages/cineplay`](packages/cineplay) |
| **`cineplay_pip`** | Optional native Picture-in-Picture plugin for Android 8+, iOS (`AVKit`), and macOS (`AVKit`) with play/pause actions and restore-to-app snapshots. | [`packages/cineplay_pip`](packages/cineplay_pip) |

---

## Platform Support

The player uses Flutter's `video_player` implementations on Android, iOS,
macOS and web. The example uses `video_player_win` on Windows and
[`cineplay_linux`](packages/cineplay_linux) with GStreamer on Linux. Desktop
apps can open separate player windows on all three platforms. Other targets
need a compatible `video_player` implementation supplied by the host.

---

## Key Capabilities

- **Zero UI-kit lock-in**: Core `cineplay` depends only on `flutter/widgets.dart` (enforced by automated design-policy tests)—no Material, Cupertino, or icon-font dependencies.
- **Replaceable chrome**: Use the built-in high-contrast accessible chrome or pass `chromeBuilder` to render your own UI against an immutable `FVideoChromeSnapshot` and safe `FVideoActions` facade.
- **Desktop-grade controls & shortcuts**:
  - `Space` / `K` play/pause · `J` / `L` / `←` / `→` seek · `↑` / `↓` volume · `M` mute
  - `0`–`9` jump to 0%–90% · `[` / `]` playback speed · `Backspace` reset to 1×
  - `,` / `.` frame-by-frame step · `R` rotate 90° · `Z` toggle Fit/Fill
  - `F` fullscreen · `P` Picture-in-Picture · `Esc` exit fullscreen/PiP/close
- **Chapters & timestamp parsing**: `FVideoChapter.parseFromText` turns `mm:ss` / `h:mm:ss` descriptions into timeline tick markers and active chapter state.
- **Smooth scrubbing**: `FVideoThumbnailCache` quantizes scrub positions into LRU buckets and deduplicates in-flight decodes.
- **Reliable auto-hide**: Ignores stationary/sub-pixel pointer jitter on desktop, hides promptly on pointer exit, and always honors explicit tap/click hiding even when system accessibility services are active.
- **Independent desktop windows**: Open multiple native player windows on macOS, Windows, and Linux with fullscreen and always-on-top pinning via `FVideoDesktopWindows`.

---

## Quick Start

```yaml
dependencies:
  cineplay: ^0.7.0
  # Optional: native Android/iOS/macOS Picture-in-Picture
  cineplay_pip: ^0.7.0
```

```dart
import 'package:cineplay/cineplay.dart';
import 'package:flutter/widgets.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FVideoPlayer(
      source: const FVideoSource.network('https://example.com/movie.mp4'),
      autofocus: true,
      enableScrollVolume: true,
      chapters: FVideoChapter.parseFromText('''
        0:00 Opening
        01:30 Main Story
        05:00 Credits
      '''),
    );
  }
}
```

---

## Repository Structure

```text
packages/
  cineplay/           # Core player package + multi-platform example app
  cineplay_linux/     # GStreamer backend for Git consumers and the example
  cineplay_pip/       # Optional native PiP plugin (Android, iOS, macOS)
third_party/
  fc_native_video_thumbnail/
```

---

## Development & Testing

```bash
# Core package
cd packages/cineplay && flutter analyze --fatal-infos && flutter test

# PiP plugin
cd packages/cineplay_pip && flutter analyze --fatal-infos && flutter test

# Example app
cd packages/cineplay/example && flutter analyze --fatal-infos && flutter test
```

---

## Automated Publishing (GitHub Actions + pub.dev OIDC)

[`.github/workflows/publish.yml`](.github/workflows/publish.yml) publishes `cineplay` and `cineplay_pip` in dependency order and creates a GitHub Release whenever a `v*` tag is pushed (or runs a safe dry-run via manual `workflow_dispatch`).

1. Upload the initial version of each package once manually (`flutter pub publish`) so you own the package on pub.dev.
2. In pub.dev **Admin → Automated publishing**, enable GitHub Actions for `iebb/cineplay` with tag pattern `v{{version}}`.
3. From then on, bump versions in both published packages and push a matching `vX.Y.Z` tag.

## License

BSD-3-Clause. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
