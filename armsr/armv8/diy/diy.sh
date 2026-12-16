#!/bin/bash

set -e

# Clone packages
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/kenzok8/openwrt-honk --single-branch --depth=1 clone/honk
git clone https://github.com/sbwml/luci-app-quickfile --single-branch --depth=1 clone/quickfile
git clone https://github.com/linkease/istore --single-branch --depth=1 clone/istore
git clone https://github.com/linkease/nas-packages-luci --single-branch --depth=1 clone/nas-luci
git clone https://github.com/linkease/nas-packages --single-branch --depth=1 clone/nas
git clone https://github.com/huladabang/luci-theme-maofan --single-branch --depth=1 clone/maofan

# Adjust packages
rm -rf feeds/luci/applications/luci-app-dae feeds/luci/applications/luci-app-passwall feeds/luci/applications/luci-app-samba4 feeds/packages/net/dae
cp -rf clone/amlogic/luci-app-amlogic clone/honk/luci-app-honk clone/quickfile/luci-app-quickfile feeds/luci/applications/
cp -rf clone/istore/luci/luci-app-store clone/istore/luci/luci-lib-taskd clone/istore/luci/luci-lib-xterm clone/nas-luci/luci/luci-app-quickstart feeds/luci/applications/
cp -rf clone/istore/luci/taskd feeds/packages/utils/
cp -rf clone/honk/honk clone/quickfile/quickfile clone/nas/network/services/quickstart clone/maofan/packages/maofan-stun feeds/packages/net/
cp -rf clone/maofan/packages/luci-theme-maofan feeds/luci/themes/
cp -rf clone/maofan/packages/luci-app-maofan clone/maofan/packages/maofan-data feeds/luci/applications/
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile
sed -i 's|^LUCI_DEPENDS:=+curl +tar +libuci-lua +mount-utils +luci-lib-taskd|LUCI_DEPENDS:=+curl +libuci-lua +mount-utils +luci-lib-taskd|' feeds/luci/applications/luci-app-store/Makefile
grep -q '^LUCI_DEPENDS:=+curl +libuci-lua +mount-utils +luci-lib-taskd' feeds/luci/applications/luci-app-store/Makefile || { echo 'diy: failed to patch luci-app-store Makefile'; exit 1; }

# Clean packages
rm -rf clone
