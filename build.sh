#!/usr/bin/env bash
# Builds hwcomposer.waydroid.so: waydroid-nvidia's composer recipe at a pinned commit, plus our patches/.
#   WNV_SRC=DIR   use a copy of waydroid-nvidia already on disk instead of fetching it
#   HWC_WORK=DIR  where its inputs are downloaded and built (default ./work)
set -euo pipefail
HERE=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
# v0.4.0, the release Orbylis installs on NVIDIA computers
WNV_URL=https://github.com/Shiro836/waydroid-nvidia
WNV_SHA=08dbccf378d0a24e6e56dc9d406a87c39c6e38c3
export HWC_WORK=${HWC_WORK:-$HERE/work}
SRC=$HERE/build/waydroid-nvidia

rm -rf "$SRC"; mkdir -p "$SRC"
if [ -n "${WNV_SRC:-}" ]; then
    cp -r "$WNV_SRC/." "$SRC/"
else
    git -C "$SRC" init -q
    git -C "$SRC" fetch -q --depth 1 "$WNV_URL" "$WNV_SHA"
    git -C "$SRC" checkout -q FETCH_HEAD
fi

cp "$HERE"/patches/*.patch "$SRC/hwcomposer/patches/"
# Their script finds the Wayland scanner it builds only where Debian puts libraries
grep -q -- '-Dlibdir=lib ' "$SRC/hwcomposer/provision.sh" ||
    sed -i 's|-Dprefix="\$NATPREFIX" -Dlibraries=false|-Dprefix="$NATPREFIX" -Dlibdir=lib -Dlibraries=false|' \
        "$SRC/hwcomposer/provision.sh"
grep -q -- '-Dlibdir=lib ' "$SRC/hwcomposer/provision.sh" || { echo "build.sh: provision.sh changed" >&2; exit 1; }

"$SRC/hwcomposer/provision.sh"
"$SRC/hwcomposer/build.sh" "$HERE/out"
cp "$SRC/LICENSE" "$HERE/out/LICENSE.waydroid-nvidia"
