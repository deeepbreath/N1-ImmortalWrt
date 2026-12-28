# 更新说明

每次发布（tag `ImmortalWrt_YYYYMMDD`）时，构建流程会读取本文件中对应日期的 `## YYYY-MM-DD` 小节，作为 Releases 页面的「更新内容」；如果当天没有对应小节，则自动回退为上次 Release 以来的提交记录。

## 2026-12-28

- 修复 LuCI「系统 → 管理权 → HTTP(S) Access → 重定向到 HTTPS」开关不生效：固件实际使用 nginx，该开关改的是 uhttpd 配置；现由 nginx 启动/重载时按 `uhttpd.main.redirect_https` 同步 `_redirect2ssl` 与 `_lan` 的 80 端口监听，并在 uhttpd 配置变更时自动触发 nginx reload
- uhttpd 改为监听 8080 并随开机启用，与 nginx（80/443 提供 LuCI / quickfile）共存；luci-app-amlogic 的插件自更新清理脚本和 luci-app-honk 的 postinst 中的 `uhttpd restart` 可正常执行，不再与 nginx 争抢端口
- 修复 `.config` 中 `CONFIG_PACKAGE_uhttpd=n` 导致 uhttpd 未打包的问题：改为显式启用 uhttpd 并补入 `uhttpd-mod-ubus`，恢复 LuCI「系统 → 管理权 → HTTP(S) Access」页面、uhttpd 8080 监听（含 `/ubus`）以及「重定向到 HTTPS」开关同步
- 关闭在线升级时自动写入 mainline U-Boot（`amlogic_write_bootloader` 改回 `'0'`），避免常规固件更新改写 eMMC 引导区
- 精简无 PPP 固件的 LuCI 界面：移除首次启动后残留的 PPP 系列协议脚本入口（`luci-proto-ppp` 受 `luci-nginx` 依赖约束仍会被构建，但不再出现在协议下拉框中）
- 固定第三方构建来源版本：5 个外部软件包仓库改为按固定 commit 拉取，GitHub Actions 的 checkout 与 ophub 打包器 action 固定到具体 commit SHA；`diy.sh` 不再删除 feeds 中的官方包目录（dae / passwall / samba4），并移除已失效的 rust LLVM sed 替换
- 构建稳定性与并发保护：加入 `concurrency` 串行排队（避免同日并行构建互相覆盖同名 Release 文件）、`timeout-minutes: 300` 超时上限和显式 `contents: write` 权限；rootfs 编译失败时保持并行并输出详细日志重试，不再回退到极慢的 `-j1` 单线程重编；定时构建时间调整为每月 1/16 日 UTC 02:37（北京时间 10:37），避开 GitHub 整点与午夜调度高峰
- 日期与 Release 排版修正：`FILE_DATE` 统一按北京时间（Asia/Shanghai）生成以匹配 `CHANGELOG.md` 日期，Release notes 的基本信息改为标准 Markdown 列表避免挤成一行
- 修复首次开机（无需重启一次）的脚本生效顺序：procd `rcS` 在 `S10boot` 前一次性展开 `/etc/rc.d/S*`，`99-n1-oaf` 在 `enable` 后立即 `start` `oaf-ko`，确保 `appfilter`（START=96）启动前 `oaf.ko` 已加载；`99-n1-nginx-http` 修改配置后立即重启 nginx，使 80 端口直连/跳转配置在首启即生效
- 新增 luci-app-ddns-go 插件及简体中文语言包（luci-i18n-ddns-go-zh-cn）：支持 IPv6 的动态 DNS 客户端，Web 管理界面默认监听 9876，服务默认关闭，不影响 nginx / uhttpd；同时启用 LuCI 中文语言开关（`CONFIG_LUCI_LANG_zh_Hans=y`），已安装的 LuCI 组件也会带上简体中文翻译
- root 默认密码设置为 password（与 Release 说明一致），建议首次登录后及时修改

## 2026-12-27

- 默认关闭 LuCI 的 HTTP→HTTPS 自动跳转：移除 nginx 默认的 `_redirect2ssl` 跳转服务，并让 `_lan` 同时监听 80 端口，可直接通过 `http://<IP>` 访问后台（443 端口的 HTTPS 仍保留）

## 2026-12-20

- 新增 OpenAppFilter（luci-app-oaf）插件：基于 DPI 的应用识别与家长控制 / 应用过滤，支持按用户、MAC 过滤应用；默认以旁路由模式启用（LAN 接口 eth0，关闭 flow offloading / fullcone 避免流量绕过过滤）
- 修复 OpenAppFilter 内核模块 oaf 未加载（`/proc/sys/fwx` 不存在、过滤不生效）：构建时按 flippy 内核头文件重新编译 vermagic 匹配的 `oaf.ko` 并随固件打包，开机由 `oaf-ko` 服务提前加载
- 自定义 SSH 登录 banner：ImmortalWrt ASCII 图形 + 版本行（构建时自动展开 `%D %V, %C`）
- 移除 luci-app-daede 插件及其 nginx / uwsgi 配置
- 移除旧 Release 清理步骤，历史 Release 永久保留
- Release 与固件命名改为 `ImmortalWrt_日期` / `ImmortalWrt_amlogic_*`，同步更新 amlogic 在线更新的 tag 关键字
- 构建流程清理 runner 磁盘，Releases 页面自动附带每次更新说明
