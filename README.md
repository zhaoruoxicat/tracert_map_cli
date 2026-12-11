# tracertmap 使用说明

`tracertmap` 是一个 Linux 命令行工具，用于查看到指定 IP 或域名的路由。终端会显示每一跳的 IP、三次探测的往返时间（RTT）和公网 IP 的归属地。

## 1. 安装

在项目根目录执行以下命令。适用于 Debian、Ubuntu 及其衍生发行版，APT 会自动安装所需依赖。

```sh
sudo apt install ./dist/tracertmap_1.0.0_all.deb
```

## 2. 开始追踪

在 `tracertmap` 后输入一个 IP 地址或域名。域名直接写主机名，例如 `example.com`。

```sh
tracertmap example.com                 # 追踪域名
tracertmap 1.1.1.1                     # 追踪 IPv4 地址
tracertmap -6 2606:4700:4700::1111     # 追踪 IPv6 地址
tracertmap -4 -m 15 example.com         # 使用 IPv4，最多追踪 15 跳
```

`-4` 和 `-6` 用于指定地址族，`-m` 用于设置最大跳数（默认 30）。运行 `tracertmap --help` 可查看全部参数。

## 3. 读懂结果

| 输出 | 含义 |
| --- | --- |
| `12.5 ms` | 一次探测的往返时间 |
| `*` | 一次探测超时。如果三次均超时，系统仍会继续追踪后续跳点 |
| `-` | 该次探测由同一跳中的另一个 IP 回复 |
| 非公网地址 | 此地址跳过归属地查询 |
| 归属地查询失败 | 此公网 IP 的归属地暂未查到，仍可查看其 IP 和延迟 |

公网跳点的 IP 由 IP.SB 查询，结果可包括国家、地区、城市、运营商和 ASN。查询结果默认在 `~/.cache/tracertmap/geoip.sqlite3` 缓存 30 天，也可通过 `XDG_CACHE_HOME` 指定缓存根目录。

## 从源码打包

在装有 `dpkg-deb` 的 Linux 系统上，从项目根目录执行 `./build-deb.sh`，生成的安装包位于 `dist/`。

项目行为参考 [TraceMap](https://github.com/zhaoruoxicat/tracert_map)。
