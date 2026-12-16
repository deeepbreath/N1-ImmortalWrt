#!/bin/bash

set -e

# Clone packages
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/kenzok8/openwrt-honk --single-branch --depth=1 clone/honk
git clone https://github.com/sbwml/luci-app-quickfile --single-branch --depth=1 clone/quickfile
git clone https://github.com/huladabang/luci-theme-maofan --single-branch --depth=1 clone/maofan

# Adjust packages
rm -rf feeds/luci/applications/luci-app-dae feeds/luci/applications/luci-app-passwall feeds/luci/applications/luci-app-samba4 feeds/packages/net/dae
cp -rf clone/amlogic/luci-app-amlogic clone/honk/luci-app-honk clone/quickfile/luci-app-quickfile feeds/luci/applications/
cp -rf clone/honk/honk clone/quickfile/quickfile clone/maofan/packages/maofan-stun feeds/packages/net/
cp -rf clone/maofan/packages/luci-theme-maofan feeds/luci/themes/
cp -rf clone/maofan/packages/luci-app-maofan clone/maofan/packages/maofan-data feeds/luci/applications/
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

# Clean packages
rm -rf clone
