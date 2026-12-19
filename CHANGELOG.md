# 更新说明

每次发布（tag `ImmortalWrt_YYYYMMDD`）时，构建流程会读取本文件中对应日期的 `## YYYY-MM-DD` 小节，作为 Releases 页面的「更新内容」；如果当天没有对应小节，则自动回退为上次 Release 以来的提交记录。

## 2026-12-20

- 新增 luci-app-daede 插件：dae 透明代理（eBPF 分流）的 LuCI 管理界面，固件内置 dae 后端
- 精简掉 daed 后端，luci-app-daede 默认后端改为 dae
- 内核启用 BTF / XDP sockets，使用宿主 LLVM 工具链编译 dae 的 eBPF 程序
- 新增 nginx + uwsgi CGI 中继，供 LuCI 页面与 dae 订阅导入使用
- Release 与固件命名改为 `ImmortalWrt_日期` / `ImmortalWrt_amlogic_*`，同步更新 amlogic 在线更新的 tag 关键字
- 构建流程清理 runner 磁盘并安装 llvm，Releases 页面自动附带每次更新说明
