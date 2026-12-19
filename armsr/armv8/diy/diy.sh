#!/bin/bash

set -e

# Clone packages
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/kenzok8/openwrt-daede --single-branch --depth=1 clone/daede
git clone https://github.com/kenzok8/openwrt-honk --single-branch --depth=1 clone/honk
git clone https://github.com/sbwml/luci-app-quickfile --single-branch --depth=1 clone/quickfile
git clone https://github.com/huladabang/luci-theme-maofan --single-branch --depth=1 clone/maofan

# Adjust packages
rm -rf feeds/luci/applications/luci-app-dae feeds/luci/applications/luci-app-daed feeds/luci/applications/luci-app-passwall feeds/luci/applications/luci-app-samba4 feeds/packages/net/dae feeds/packages/net/daed
cp -rf clone/amlogic/luci-app-amlogic clone/honk/luci-app-honk clone/quickfile/luci-app-quickfile feeds/luci/applications/
cp -rf clone/honk/honk clone/quickfile/quickfile clone/maofan/packages/maofan-stun feeds/packages/net/
cp -rf clone/maofan/packages/luci-theme-maofan feeds/luci/themes/
cp -rf clone/maofan/packages/luci-app-maofan clone/maofan/packages/maofan-data feeds/luci/applications/
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

# daede (dae + luci-app-daede, with daed kept only as a sibling source dir):
# keep the three packages as siblings under package/daede, because
# luci-app-daede's Makefile reads its defaults from ../dae and ../daed.
mkdir -p package/daede
cp -rf clone/daede/dae clone/daede/daed clone/daede/luci-app-daede package/daede/
# dae / daed go.mod require Go 1.27, while ImmortalWrt 25.12 defaults to golang 1.26.
sed -i 's|^PKG_BUILD_DEPENDS:=golang/host bpf-headers|PKG_BUILD_DEPENDS:=golang1.27/host bpf-headers|' package/daede/dae/Makefile package/daede/daed/Makefile
grep -q '^PKG_BUILD_DEPENDS:=golang1.27/host bpf-headers' package/daede/dae/Makefile && grep -q '^PKG_BUILD_DEPENDS:=golang1.27/host bpf-headers' package/daede/daed/Makefile || { echo 'diy: failed to switch dae/daed to golang1.27'; exit 1; }
# luci-app-daede runs po2lmo without declaring the luci-base host tool dependency.
sed -i 's|^PKG_MAINTAINER:=kenzok8$|PKG_MAINTAINER:=kenzok8\nPKG_BUILD_DEPENDS:=luci-base/host|' package/daede/luci-app-daede/Makefile
grep -q '^PKG_BUILD_DEPENDS:=luci-base/host' package/daede/luci-app-daede/Makefile || { echo 'diy: failed to add luci-base/host dependency to luci-app-daede'; exit 1; }
# The firmware only builds dae: make luci-app-daede default to the dae backend
# instead of pulling in (and pointing its default config at) daed.
sed -i 's|default PACKAGE_$(PKG_NAME)_daed|default PACKAGE_$(PKG_NAME)_dae|' package/daede/luci-app-daede/Makefile
grep -q 'default PACKAGE_$(PKG_NAME)_dae' package/daede/luci-app-daede/Makefile || { echo 'diy: failed to set luci-app-daede default backend to dae'; exit 1; }
sed -i "s|option active_backend 'daed'|option active_backend 'dae'|" package/daede/luci-app-daede/root/etc/config/daede
grep -q "option active_backend 'dae'" package/daede/luci-app-daede/root/etc/config/daede || { echo 'diy: failed to set daede active_backend to dae'; exit 1; }

# Clean packages
rm -rf clone
