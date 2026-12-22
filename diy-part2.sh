#!/bin/bash
set -e
# Modify default IP
sed -i 's/192.168.1.1/192.168.6.1/g' package/base-files/files/bin/config_generate
grep -q "192.168.6.1" package/base-files/files/bin/config_generate || { echo "ERROR: default IP sed 未命中"; exit 1; }

# Modify default theme
sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile
grep -q "luci-theme-argon" feeds/luci/collections/luci/Makefile || echo "WARNING: Argon 主题 sed 未命中"

# Add luci-app-adguardhome-tk（固定版本 2.8.0）
rm -rf package/luci-app-adguardhome-tk
git clone https://github.com/w9315273/luci-app-adguardhome.git package/luci-app-adguardhome-tk
git -C package/luci-app-adguardhome-tk checkout 41a19fecf3493a761479188985616467a742f9cf
