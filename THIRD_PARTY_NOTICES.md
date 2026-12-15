# Third-party notices

The repository license covers original Cineplay source. It does not
relicense third-party projects, downloaded SDKs, CDMs, or media.

## fc_native_video_thumbnail

`third_party/fc_native_video_thumbnail` is a copy of Mgenware's
`fc_native_video_thumbnail` 3.0.1 without its Linux plugin, example, and build
caches. It is BSD-3-Clause; the upstream license is preserved verbatim at
`third_party/fc_native_video_thumbnail/LICENSE`.

Upstream: https://github.com/mgenware/fc_native_video_thumbnail

The only change is dropping the Linux platform. That plugin linked the build
host's `libavformat`, `libavcodec`, and `libswscale` (FFmpeg 6), which made
Linux bundles larger and unable to start on distributions without them.

## Flutter templates and dependencies

The example includes Flutter-generated platform templates and default assets,
licensed under the Flutter Authors' BSD-3-Clause license. Runtime dependencies
retain their own licenses. Major direct dependencies include Flutter and
`video_player` (BSD-3-Clause), `fc_native_video_thumbnail` (BSD-3-Clause), and
`multi_window_manager` (MIT).

Generated Flutter application notices must remain in distributed artifacts.
