# 项目简介

本固件适配斐讯 N1 旁路由模式，固件包含完整 IPv6 支持，追求轻量，不具备 PPPoE、WiFi 相关功能。仅包含以下 luci-app 与主题：

- [luci-app-adguardhome](https://github.com/immortalwrt/luci/tree/openwrt-25.12/applications/luci-app-adguardhome)：AdGuard Home，DNS 去广告。LuCI 界面与核心一起编入固件
- [luci-app-amlogic](https://github.com/ophub/luci-app-amlogic)：系统更新、文件传输、CPU 调频等
- [luci-app-ddns-go](https://github.com/immortalwrt/luci/tree/openwrt-25.12/applications/luci-app-ddns-go)：DDNS-Go 动态域名解析（含简体中文语言包），支持 IPv6，内置 Web 管理界面（默认监听 9876，服务默认关闭）
- [luci-app-dockerman](https://github.com/immortalwrt/luci/tree/openwrt-25.12/applications/luci-app-dockerman)：Docker 管理界面（JS 版）
- [luci-app-honk](https://github.com/kenzok8/openwrt-honk)：基于 eBPF 分流的透明代理工具。流量在内核态分流，直连流量几乎零开销，配置沿用 dae 风格
- [luci-app-maofan](https://github.com/huladabang/luci-theme-maofan)：MaoFan 家庭网络仪表盘（配合 maofan-data / maofan-stun / nlbwmon）
- [luci-app-oaf](https://github.com/destan19/OpenAppFilter)：OAF（OpenAppFilter）家长控制 / 应用过滤插件，基于 DPI 识别应用，支持按用户、MAC 过滤；已默认以旁路由模式启用（LAN 接口 eth0）
- [luci-app-quickfile](https://github.com/sbwml/luci-app-quickfile)：网页端文件管理器。依赖 nginx，LuCI 的 Web 服务也随之换成 nginx
- [luci-theme-maofan](https://github.com/huladabang/luci-theme-maofan)：MaoFan 主题，已设为默认主题

# 致谢

本项目基于 [ImmortalWrt-25.12](https://github.com/immortalwrt/immortalwrt/tree/openwrt-25.12) 源码编译，使用 ophub 的[脚本](https://github.com/ophub/amlogic-s9xxx-openwrt)和 flippy 的[内核](https://github.com/ophub/kernel/releases/tag/kernel_flippy)打包成完整固件，感谢开发者们的无私分享。

flippy 固件的更多细节参考[恩山论坛帖子](https://www.right.com.cn/forum/thread-4076037-1-1.html)。
