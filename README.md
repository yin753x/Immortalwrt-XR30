# ImmortalWrt XR30

CMCC XR30 NAND (U-Boot mod) firmware build based on
chasey-dev/immortalwrt-mt798x-rebase branch `25.12`.

That branch has no XR30 device; `patches/xr30/` ports `cmcc_xr30-nand`
from the same repo's `openwrt-24.10-6.6` branch (DTS adapted to the
25.12 FIT/overlay layout, NAND partition layout unchanged).
