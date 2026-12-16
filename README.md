# ImmortalWrt x86-64 旁路由

适用于 Proxmox VE 的单网口虚拟机。基于 [wukongdaily/ImmortalWrt-ImageBuilder](https://github.com/wukongdaily/ImmortalWrt-ImageBuilder/tree/c076b2fd36377c6f6a3da13814ab821df8598a30) 的 x86-64 配置、构建脚本和工作流改编，每次构建自动选择 [ImmortalWrt](https://downloads.immortalwrt.org/releases/) 和 [Nikki](https://github.com/nikkinikki-org/OpenWrt-nikki/releases/latest) 的最新稳定版。缺少匹配的 x86_64 APK 或校验值时会终止发布。镜像，含 Mihomo、LuCI 和简体中文翻译。

从 [Releases](https://github.com/0xruth1ezz/immortalwrt-pve/releases) 下载压缩镜像，用 `sha256sum -c SHA256SUMS` 校验后解压。使用 SeaBIOS、VirtIO 磁盘、一个 VirtIO 网口和串口控制台 `serial0`。根分区为 2 GiB，采用 SquashFS 加可写覆盖层。

## 首次启动

先断开虚拟网卡，在串口控制台按回车，执行 `passwd` 设置 root 密码。镜像默认不自动启动 LAN，禁用 DHCP 服务、DHCPv6、RA 和 Nikki。将以下示例的地址改为本地可用的固定地址和主路由地址，确保旁路由地址不在 DHCP 分配范围内。

```sh
uci set network.lan.ipaddr='192.168.1.2'
uci set network.lan.netmask='255.255.255.0'
uci set network.lan.gateway='192.168.1.1'
uci set network.lan.dns='192.168.1.1'
uci set network.lan.auto='1'
uci commit network
reboot
```

接通虚拟网卡后访问旁路由的 LuCI。仅在需要使用旁路由的设备上将 IPv4 网关和 DNS 指向它。单臂转发已启用 LAN 地址伪装，并关闭 ICMP 重定向。要使用代理，请在 LuCI 的 Nikki 页面导入自己的配置，选择配置并启用服务。IPv6 流量仍可经主路由直连。

## 重新构建

在 Actions 中手动运行 **ImmortalWrt x86-64**。工作流校验 Nikki 软件包的 SHA-256，在 GitHub 托管运行器中生成镜像，检查软件包清单并创建 Release。请勿将密码、订阅或家庭网络配置提交到仓库。
