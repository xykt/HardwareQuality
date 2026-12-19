<p align="center">
<img src="https://hits.xykt.de/hardware.svg?action=view&count_bg=%2379C83D&title_bg=%23555555&title=Runs&edge_flat=false"/> 
<img src="https://hits.xykt.de/hardware_github.svg?action=hit&count_bg=%233DC8C0&title_bg=%23555555&title=Visits&edge_flat=false"/> 
<a href="/LICENSE"><img src="https://img.shields.io/badge/License-XYCS--1.0-blue.svg" alt="license" /></a>  
</p>

> **Modification Notice（修改声明）**: This repository is an **unofficial modified version** of the Original Project [xykt/HardwareQuality](https://github.com/xykt/HardwareQuality), modified by Z1rconium ([Z1rconium/HardwareQuality](https://github.com/Z1rconium/HardwareQuality)) on 2026-12-18. It is **not an official release** of the Original Project. Summary of changes: added NodeImage PNG report upload feature (configured via `NODEIMAGE_API_KEY` environment variable) and automatic python3-pil dependency installation. This version remains licensed under XYCS-1.0.

## Hardware Quality Check Script  -  [硬件质量体检脚本 (CN)](https://github.com/xykt/HardwareQuality)

**Supported OS / Platforms: Ubuntu | Debian | Linux Mint | Fedora | Red Hat Enterprise Linux (RHEL) | CentOS | Arch Linux | Manjaro | Alpine Linux | AlmaLinux | Rocky Linux | Anolis OS | Alibaba Cloud Linux | SUSE Linux | openSUSE | Void Linux | Windows (via Docker)**

- Bilingual support (Chinese / English)
- Elegant layout with intuitive presentation, optimized for single-screen display across multiple terminals, easy to screenshot and share
- Supports servers / VPS virtual machines / containers / bare metal, covering ARM and AMD multi-architecture devices
- Comprehensive hardware information collection for CPU / GPU / memory / disks / motherboard / sound card / network card, etc.
- Automated sysbench / fio / Geekbench tests for CPU / GPU / memory / disks, with visual benchmark comparison for clear performance insight
- Automatically detects operating system distribution, kernel version, and runtime environment to understand system status
- Motherboard: Collects motherboard model, BIOS information, and onboard devices including sound cards and network cards; suitable for server and industrial equipment identification
- CPU: Fully parses CPU model, architecture, cores, threads, and frequency; stress testing provides intuitive performance insight while monitoring temperature for optimization evaluation
- GPU: Automatically detects discrete and integrated GPUs, parses vendor and device information, analyzes driver environment, monitors temperature, and provides intuitive scoring
- Memory: Retrieves total, used/available memory and usage rate; counts memory slots and modules; tests bandwidth and latency; adapts to multi-channel and server memory configurations
- Disk: Supports SATA / NVMe / RAID device detection, automatically matches mount points with test devices, parses SMART / NVMe health data, and uses fio performance tests to fully simulate CrystalDiskMark / ATTO visual test workloads
- JSON output for big data analysis

#### Screenshots
| Standard Test |
| ---------------- |
| ![test](https://github.com/xykt/HardwareQuality/raw/main/res/test_en.png) |

| Disk Mode | Verbose Mode |
| ---------------- | ---------------- |
| ![disk](https://github.com/xykt/HardwareQuality/raw/main/res/disk_en.png) | ![disk](https://github.com/xykt/HardwareQuality/raw/main/res/verbose_en.png) |

## Usage

### Easy Mode: Interactive Interface

![Hardware](https://github.com/xykt/ScriptMenu/raw/main/res/Hardware_EN.png)

##### Bash：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -EM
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
*Due to Windows architecture limitations, full hardware information cannot be obtained*

### Advanced Mode: Run with Parameters

![Help](https://github.com/xykt/HardwareQuality/raw/main/res/help.png)

##### Standard Check:
````bash
bash <(curl -Ls https://hw.z1rconium.org)
````

##### Fast Mode:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -F
````

##### Disk Mode:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -D
````

##### Verbose Mode:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -V
````

##### Specify Disk Test Directory:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -d /path/to/testdir
````

##### Skip specific sections:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -S 1234567
````

##### Bilingual support:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -l cn|en
````

##### JSON output（[输出示例](https://github.com/xykt/HardwareQuality/blob/main/res/output.json)）：
````bash
bash <(curl -Ls https://hw.z1rconium.org) -j
````

##### Output report to file in ANSI/JSON/Text format:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -o /path/to/file.ansi
bash <(curl -Ls https://hw.z1rconium.org) -o /path/to/file.json
bash <(curl -Ls https://hw.z1rconium.org) -o /path/to/file.txtoranyother
````

##### Skip checking OS and dependencies:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -n
````

##### Auto-install dependencies:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -y
````

##### Display Full IP Address and Path Information in Report:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -f
````

##### Privacy mode - Disable online report link:
````bash
bash <(curl -Ls https://hw.z1rconium.org) -p
````
*Since Geekbench 5 forcibly uploads test results, Geekbench 5 testing is disabled in privacy mode to strictly ensure zero data uploads.*

##### Auto upload report image to NodeImage:
Pass a [NodeImage](https://www.nodeimage.com) API key with `-k` or `--nodeimage-api-key` to upload the PNG report after testing.

```bash
bash <(curl -Ls https://hw.z1rconium.org) -k "your_api_key_here"
```

The command-line key overrides `NODEIMAGE_API_KEY`. A key entered directly may appear in shell history and process listings. To enter it privately, use the following commands.

```bash
read -rsp "NodeImage API Key: " NODEIMAGE_API_KEY && echo
export NODEIMAGE_API_KEY
bash <(curl -Ls https://hw.z1rconium.org)
unset NODEIMAGE_API_KEY
```

*Requires Python3 + PIL (Pillow) for image generation; the script attempts to auto-install `python3-pil` and the `fonts-unifont` font. Rendering preserves the original terminal colors*
*Images are not uploaded in privacy mode (`-p`)*

##### Docker (supports runtime arguments; insert them before the ```&```):
- Linux命令行
````bash
docker run --rm -it --privileged --net=host --pid=host -v /:/host:ro xykt/hardwarequality && docker rmi xykt/hardwarequality > /dev/null 2>&1
````

- Windows (CMD)
````cmd
docker run --rm -it --privileged xykt/hardwarequality & docker rmi xykt/hardwarequality > NUL 2>&1
````
*Due to Windows architecture limitations, full hardware information cannot be obtained*

## Script Updates

2026/12/18 23:59 Refine PNG rendering: fully handle symbol widths, fg/bg colors, bold/dim/italic/underline and 256-color/RGB; font-metric cell sizing and two-pass (background-then-glyph) drawing so wide glyphs are never overwritten; extra line height for underline

2026/02/06 12:00 Add automatic report-to-PNG conversion and upload to NodeImage (configured via NODEIMAGE_API_KEY environment variable)

2026/02/05 16:50 Add HQ Weighted Hardware Benchmark

2026/01/28 20:00 Add verbose mode to show benchmark score details

2026/01/16 00:00 Script Released

## Contributions

**Server Sponsors​ *(No ranking implied)*:**

| Sponsor | Logo | Link | 
| - | - | - |  
| LisaHost</br>丽萨主机 | ![lisa_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_lisa.png) | [https://lisahost.com](https://lisahost.com)| 
| KFCHost | ![kfchost_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_kfchost.png) | [https://kfchost.com](https://kfchost.com)|  
| RFCHost | ![rfchost_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_rfchost.png) | [https://rfchost.com](https://rfchost.com)| 
| PO0 | ![po0_logo](https://raw.githubusercontent.com/xykt/HardwareQuality/main/res/sponsor/logo_po0.png) | [https://po0.io](https://po0.io)| 

##### *E-Mail: sponsor@check.place Telegram Bot: https://t.me/xythebot*
**Only accepting merchants with long-term stable operations and good reputation*

**Acknowledgments:**

- Thanks to [酒神@Nodeseek](https://www.nodeseek.com/space/9#/general) for technical support and valuable feedback.

**Stars History:**

![Stargazers over time](https://star.xykt.de/xykt/HardwareQuality.svg?width=1024&height=400&maxRequestPages=20&xTicks=9&yTicks=6&showTitle=false&samplePointRadius=4&lineColor=darkred&samplePointColor=darkred&fillColor=darkred)

**Daily Runs History:**

![daily_runs_history](https://hits.xykt.de/history/hardware.svg?days=46&chartType=bar&title=Daily%20Runs%20of%20Hardware%20Quality%20Script&width=1024&height=400&color=darkred)
