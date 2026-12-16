# Cineplay Linux

A repository-local Flutter `video_player` plugin using GStreamer. It supports
local file URIs and HTTP(S) playback without custom headers. Flutter registers
the plugin when the host adds it as a dependency.

On Debian and Ubuntu install `libgstreamer1.0-dev` and
`libgstreamer-plugins-base1.0-dev` to build. Install playback plugins for
your media, such as `gstreamer1.0-plugins-good` and `gstreamer1.0-libav`.

Adapted from Mithka's Linux backend at `59fd303b` under the BSD 3-Clause license.
