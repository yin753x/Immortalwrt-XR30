#!/bin/bash
# Run inside openwrt source before feeds update.
set -euo pipefail
# Nikki (mihomo transparent proxy) feed
grep -q "^src-git nikki " feeds.conf.default || \
  echo "src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main" >> feeds.conf.default
# luci-app-adguardhome (w9315273) as a local package
if [ ! -d package/luci-app-adguardhome ]; then
  git clone --depth 1 https://github.com/w9315273/luci-app-adguardhome.git package/luci-app-adguardhome
fi
