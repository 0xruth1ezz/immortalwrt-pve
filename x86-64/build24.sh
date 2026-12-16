#!/bin/bash
# Adapted from wukongdaily/ImmortalWrt-ImageBuilder x86-64/build24.sh
set -eu
PACKAGES="curl luci-i18n-firewall-zh-cn luci-i18n-package-manager-zh-cn openssh-sftp-server"
PACKAGES="$PACKAGES mihomo-meta nikki luci-app-nikki luci-i18n-nikki-zh-cn"
make image PROFILE="generic" PACKAGES="$PACKAGES" FILES="/home/build/immortalwrt/files" ROOTFS_PARTSIZE=2048
