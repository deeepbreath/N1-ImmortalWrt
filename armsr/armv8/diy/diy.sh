#!/bin/bash

set -euo pipefail

# Clone packages at pinned commits for reproducible builds
clone_pinned() {
    local repo="$1" dest="$2" rev="$3"
    git init -q "$dest"
    git -C "$dest" remote add origin "$repo"
    git -C "$dest" fetch -q --depth=1 origin "$rev"
    git -C "$dest" checkout -q --detach FETCH_HEAD
}

rm -rf clone
clone_pinned https://github.com/ophub/luci-app-amlogic clone/amlogic 27eb5fe501e1607b7725aa6ffe38fb9597a92b1f
clone_pinned https://github.com/kenzok8/openwrt-honk clone/honk cc523f574ad42a40342e1d05905c3a33ae2fb0ff
clone_pinned https://github.com/sbwml/luci-app-quickfile clone/quickfile ef2ca5d16ad1156539930d8763c3069f6ac4eb12
clone_pinned https://github.com/huladabang/luci-theme-maofan clone/maofan c9e3261bfbc8ed05192b81d4aec982d86a3dfea9
clone_pinned https://github.com/destan19/OpenAppFilter clone/openappfilter 282ea051b10a4c0ffc67037d631793b655c50b9d

# Adjust packages (keep stock feed directories intact so git feeds stay clean)
cp -rf clone/amlogic/luci-app-amlogic clone/honk/luci-app-honk clone/quickfile/luci-app-quickfile feeds/luci/applications/
cp -rf clone/honk/honk clone/quickfile/quickfile clone/maofan/packages/maofan-stun feeds/packages/net/
cp -rf clone/maofan/packages/luci-theme-maofan feeds/luci/themes/
cp -rf clone/maofan/packages/luci-app-maofan clone/maofan/packages/maofan-data feeds/luci/applications/

# Set the default root password to "password" (same hash as ophub's default config)
sed -i 's/^root:::/root:$1$V4UetPzk$CYXluq4wUazHjmCDBCqXF.::/' package/base-files/files/etc/shadow
grep -q '^root:\$1\$V4UetPzk\$CYXluq4wUazHjmCDBCqXF\.:' package/base-files/files/etc/shadow

# OpenAppFilter (luci-app-oaf pulls in appfilter + kmod-oaf)
mkdir -p package/OpenAppFilter
cp -rf clone/openappfilter/luci-app-oaf clone/openappfilter/open-app-filter clone/openappfilter/oaf package/OpenAppFilter/

# Clean packages
rm -rf clone
