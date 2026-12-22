#!/bin/sh
set -e
cd "$(dirname "$0")/.."
SRC=Cube/ATLAS/CA35/DeviceTree/ATLAS
DST=buildroot-external-atlas/board/atlas

for d in optee-os tf-a u-boot; do
  rm -rf "$DST/$d"
  cp -r "$SRC/$d" "$DST/$d"
done

# kernel files go in an st/ subfolder so they sit next to the SoC dtsi files
rm -rf "$DST/kernel"
mkdir -p "$DST/kernel/st"
cp -r "$SRC/kernel/." "$DST/kernel/st/"

# U-Boot's SoC dtsi has no icache/dcache labels
for f in "$DST"/u-boot/*.dts; do
  sed -i '/^&dcache {/,/^};/d; /^&icache {/,/^};/d' "$f"
done

for f in "$DST"/tf-a/*.dts "$DST"/tf-a/*.dtsi; do
  sed -i '/^&combophy[[:space:]]*{/,/^};/d; /^&usb2_phy2[[:space:]]*{/,/^};/d; /^&usb3dr[[:space:]]*{/,/^};/d' "$f"
done
echo "synced"
