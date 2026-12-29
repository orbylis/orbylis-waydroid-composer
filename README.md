# orbylis-waydroid-composer

Orbylis's build of Waydroid's hardware composer, `hwcomposer.waydroid.so`: the
[waydroid-nvidia](https://github.com/Shiro836/waydroid-nvidia) recipe and patches at a pinned release, plus ours.

```bash
./build.sh
```

The result is `out/hwcomposer.waydroid.stripped.so`. The first run downloads the Android NDK, a few source
repositories and the Waydroid images (to link against); every input is pinned by waydroid-nvidia's `pins.env`.

## Our patches
| # | What |
|---|---|
| 0023 | In multi-window mode an app's window is the size of the app, not a maximized window of the whole Android display |

Not yet: a resize or maximize asked for by the desktop doesn't reach Android.

## A new waydroid-nvidia release
Change `WNV_SHA` in `build.sh` (and renumber our patches after theirs) together with the release Orbylis installs.

waydroid-nvidia's files keep their own licences; the composer is from Waydroid (Apache-2.0).
