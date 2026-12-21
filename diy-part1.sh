#!/bin/bash
# nikki feed（feeds update 之前执行）
grep -q "nikki" feeds.conf.default || \
  echo "src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main" >> feeds.conf.default
