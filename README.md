<p align="center">
<img src="https://hits.xykt.de/hardware.svg?action=view&count_bg=%2379C83D&title_bg=%23555555&title=Runs&edge_flat=false"/> 
<img src="https://hits.xykt.de/hardware_github.svg?action=hit&count_bg=%233DC8C0&title_bg=%23555555&title=Visits&edge_flat=false"/> 
<a href="/LICENSE"><img src="https://img.shields.io/badge/License-XYCS--1.0-blue.svg" alt="license" /></a>  
</p>

> **修改声明（Modification Notice）**：本仓库是基于原项目 [xykt/HardwareQuality](https://github.com/xykt/HardwareQuality) 的**非官方修改版本**，由 Z1rconium（[Z1rconium/HardwareQuality](https://github.com/Z1rconium/HardwareQuality)）于 2026-12-18 修改，**并非原项目官方发布版本**。修改内容：新增 NodeImage 图床 PNG 报告上传功能（通过 `NODEIMAGE_API_KEY` 环境变量配置）及 python3-pil 依赖自动安装。本版本继续遵循 XYCS-1.0 许可证。

## 硬件质量体检脚本  -  [Hardware Quality Check Script (EN)](https://github.com/xykt/HardwareQuality/blob/main/README_EN.md)

**支持OS/Platform：Ubuntu | Debian | Linux Mint | Fedora | Red Hat Enterprise Linux (RHEL) | CentOS | Arch Linux | Manjaro | Alpine Linux | AlmaLinux | Rocky Linux | Anolis OS | Alibaba Cloud Linux | SUSE Linux | openSUSE | Void Linux | Windows (via Docker)**

- 中英文双语言支持
- 精美排版，直观显示，多终端单屏优化展示，便于截图分享
- 服务器/VPS虚拟机/容器/裸金属包络ARM/AMD多架构设备
- CPU/GPU/内存/硬盘/主板/声卡/网卡等全面的硬件信息采集
- 自动化sysbench/fio/Geekbench针对CPU/GPU/内存/硬盘作全面测评，可视化基准对比，性能一目了然
- 自动识别操作系统发行版、内核版本与运行环境，了解系统运行状态
- 主板：采集主板型号、BIOS信息与板载设备，包括声卡网卡等，适用于服务器与工控设备识别
- CPU：全面解析CPU型号、架构、核心、线程数与频率信息，烤机测试直观了解性能，同时监测烤机温度，方便评估优化
- 显卡：自动识别独立显卡与集成显卡，解析厂商与设备信息，分析驱动环境，监测温度，直观评分
- 内存：获取总容量、已用/可用内存及使用率，统计内存插槽与条数，测试带宽与延迟，适配多通道与服务器内存配置
- 硬盘：支持SATA/NVMe/RAID设备识别，自动匹配挂载点与测试设备，解析SMART/NVMe健康数据，通过fio性能测试完整模拟CrystalDiskMark/ATTO可视化测试工况
- Json输出便于大数据分析

#### 屏幕截图
|标准测试|
| ---------------- |
|![test](https://github.com/xykt/HardwareQuality/raw/main/res/test_cn.png)|

|硬盘模式|深度模式|
| ---------------- | ---------------- |
|![disk](https://github.com/xykt/HardwareQuality/raw/main/res/disk_cn.png)|![disk](https://github.com/xykt/HardwareQuality/raw/main/res/verbose_cn.png)|

## 使用方法

### 便捷模式：交互界面

![Hardware](https://github.com/xykt/ScriptMenu/raw/main/res/Hardware_CN.png)

##### Bash：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -M
````

##### Docker：
- Linux
````bash
docker run --rm -it --privileged --net=host --pid=host -v /:/host:ro xykt/check -H && docker rmi xykt/check > /dev/null 2>&1
````

- Windows (CMD)
````bash
docker run --rm -it --privileged xykt/check -H & docker rmi xykt/check > NUL 2>&1
````
*Windows架构限制无法获得完整硬件信息*

### 高级模式：参数运行

![Help](https://github.com/xykt/HardwareQuality/raw/main/res/help.png)

##### 标准检测：
````bash
bash <(curl -Ls https://hw.z1rconium.org)
````

##### 快速模式：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -F
````

##### 硬盘模式：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -D
````

##### 深度模式：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -V
````

##### 指定硬盘检测路径：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -d /path/to/testdir
````

##### 跳过任意章节：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -S 1234567
````

##### 中英文双语支持：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -l cn|en
````

##### Json输出（[输出示例](https://github.com/xykt/HardwareQuality/blob/main/res/output.json)）：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -j
````

##### 输出报告ANSI/JSON/纯文本至文件：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -o /path/to/file.ansi
bash <(curl -Ls https://hw.z1rconium.org) -o /path/to/file.json
bash <(curl -Ls https://hw.z1rconium.org) -o /path/to/file.txtoranyother
````

##### 跳过检测系统及安装依赖：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -n
````

##### 自动安装依赖：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -y
````

##### 报告展示完整IP地址及路径信息：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -f
````

##### 隐私模式——禁用在线报告生成功能：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -p
````
*由于Geekbench5会强制上传测试结果，因此隐私模式会禁用Geekbench5测试，严格确保0上传*

##### 自动上传报告图片到NodeImage图床：
使用 `-k` 或 `--nodeimage-api-key` 传入 [NodeImage](https://www.nodeimage.com) API 密钥，测试结束后自动上传 PNG 报告。

```bash
bash <(curl -Ls https://hw.z1rconium.org) -k "your_api_key_here"
```

命令行参数优先于环境变量 `NODEIMAGE_API_KEY`。直接输入的密钥可能出现在命令历史和进程列表中。可用以下方式隐藏输入。

```bash
read -rsp "NodeImage API Key: " NODEIMAGE_API_KEY && echo
export NODEIMAGE_API_KEY
bash <(curl -Ls https://hw.z1rconium.org)
unset NODEIMAGE_API_KEY
```

*需要 Python3 + PIL（Pillow）库用于图片生成，脚本会尝试自动安装 `python3-pil` 和 `fonts-unifont` 字体；渲染保留终端原有彩色效果*
*隐私模式（`-p`）下不会上传图片*

##### Docker（支持运行参数，须在```&```前插入）（不建议）：
- Linux命令行
````bash
docker run --rm -it --privileged --net=host --pid=host -v /:/host:ro xykt/hardwarequality && docker rmi xykt/hardwarequality > /dev/null 2>&1
````

- Windows (CMD)
````cmd
docker run --rm -it --privileged xykt/hardwarequality & docker rmi xykt/hardwarequality > NUL 2>&1
````
*Windows架构限制无法获得完整硬件信息*

## 脚本更新

2026/12/18 23:59 完善PNG报告渲染：完整处理特殊符号宽度、前景/背景色、粗体/暗淡/斜体/下划线与256色/RGB，按字体度量分格、双遍绘制（先底色后字形）修复宽字符被覆盖，行高预留下划线空间

2026/02/06 12:00 增加自动将测试报告转换为PNG图片并上传到NodeImage图床的功能（通过NODEIMAGE_API_KEY环境变量配置）

2026/02/05 16:50 增加HQ硬件加权评分功能

2026/01/28 20:00 更新深度模式，展示全部测试细节

2026/01/16 00:00 脚本发布

## 脚本贡献

**服务器赞助商（排名不分先后）**

| 赞助商 | 商标 | 网址 | 
| - | - | - |  
| LisaHost</br>丽萨主机 | ![lisa_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_lisa.png) | [https://lisahost.com](https://lisahost.com)| 
| KFCHost | ![kfchost_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_kfchost.png) | [https://kfchost.com](https://kfchost.com)|  
| RFCHost | ![rfchost_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_rfchost.png) | [https://rfchost.com](https://rfchost.com)| 
| PO0 | ![po0_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_po0.png) | [https://po0.io](https://po0.io)| 

##### *E-Mail: sponsor@check.place Telegram Bot: https://t.me/xythebot*
**仅接受长期稳定运营，信誉良好的商家*

**Acknowledgments:**

- 感谢[酒神@Nodeseek](https://www.nodeseek.com/space/9#/general)，你为脚本提供了技术支持及宝贵建议

**Stars History:**

![Stargazers over time](https://star.xykt.de/xykt/HardwareQuality.svg?width=1024&height=400&maxRequestPages=20&xTicks=9&yTicks=6&showTitle=false&samplePointRadius=4&lineColor=darkred&samplePointColor=darkred&fillColor=darkred)

**Daily Runs History:**

![daily_runs_history](https://hits.xykt.de/history/hardware.svg?days=46&chartType=bar&title=硬件质量脚本每日运行量统计&width=1024&height=400&color=darkred)
