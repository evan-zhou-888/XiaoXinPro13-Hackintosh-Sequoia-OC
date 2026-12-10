# 联想小新 Pro 13 (2019/2020) 黑苹果 OpenCore 1.0.8 EFI — macOS 15.8.3 Sequoia

### Lenovo XiaoXin Pro 13 / IdeaPad S540-13IML (Intel i5-10210U / Comet Lake-U)  |  [English](README_EN.md)

<p align="center">
  <a href="https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/stargazers"><img src="https://img.shields.io/github/stars/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC?style=flat-square&color=f59e0b" alt="GitHub Stars" /></a>
  <a href="https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/releases"><img src="https://img.shields.io/github/v/release/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC?style=flat-square&color=2563eb" alt="Latest Release" /></a>
  <img src="https://img.shields.io/badge/OpenCore-1.0.8-0ea5e9?style=flat-square" alt="OpenCore 1.0.8" />
  <img src="https://img.shields.io/badge/macOS-15.8.3%20Sequoia-16a34a?style=flat-square" alt="macOS 15.8.3 Sequoia" />
  <img src="https://img.shields.io/badge/Intel%20AX201-Wi--Fi%206%20%2B%20BT%20(%E5%85%8D%20OCLP)-10b981?style=flat-square" alt="Intel AX201" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-64748b?style=flat-square" alt="MIT License" /></a>
</p>

> **觉得有帮助的话，欢迎点个右上角 ⭐ Star 支持一下！** 你的 Star 能让更多还在找小新 Pro 13 升级 **macOS 15 Sequoia** 方案的机友更快搜到这份实测可用的 EFI 与避坑指南。

---

## 核心亮点（为什么选择本仓库？）

目前社区经典仓库（如 `daliansky`、`lovesakuratears` 等）多停留在 macOS 13/14 或已停止维护。本项目基于社区优秀底层，完成了 **macOS 15.8.3 Sequoia (Build 24H241)** 的全套实战升级与长期使用级调优：

- **真正实测跑通 macOS 15.8.3 Sequoia**：OpenCore **1.0.8**（`ocvalidate` 0 报错），支持从 macOS 13 Ventura 无缝平滑升级。
- **原装 Intel AX201 免 OCLP 原生 Wi-Fi 6 + 蓝牙**：内置双内核 `AirportItlwm-Sequoia` (`laobamac/itlwm` v2.4.0) + `itlwm_he=1` 握手 **802.11ax**，配合 Dortania `IntelBTPatcher 2.5.0` 修复 Sequoia 蓝牙，无需打 OCLP 补丁、不破 SIP。
- **彻底根治 macOS 15 开机进登录界面持续花屏**：针对 i5-10210U 无 eDRAM 特性，切换至 `00009B3E / 9B3E0000` + `AAPL,GfxYTile`，实测冷启动登录完全不花屏，Metal 3 与 2560×1600 HiDPI 满血运行。
- **真·低功耗深度睡眠 + 800 MHz 变频节能**：插电 `Deep Idle` 秒醒，拔电 `hibernatemode=25`（S4 写盘休眠，唤醒约 `1.7s`），集成 `NVMeFix 1.1.3` + `CPUFriend`（基于 15.8.3 原生电源表生成）。
- **开箱即用 Releases 打包**：前往 [Releases 页面](https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/releases) 可直接下载脱敏后的成品 `EFI` 压缩包，填入自己的三码即可引导。

---

## 系统预览

<p align="center">
  <img src="assets/about-this-mac.png" width="300" alt="联想小新 Pro 13 黑苹果 macOS Sequoia 15.8.3 关于本机" />
</p>

---

## 一、实测硬件配置

| 部件 | 实测型号 / 参数 |
|---|---|
| 机型 | Lenovo XiaoXin Pro 13 / IdeaPad S540-13IML（2019 / 2020 款 Intel） |
| CPU | Intel Core i5-10210U (4C/8T, Comet Lake-U, GT2 无 eDRAM) |
| 核显 | Intel UHD Graphics (`00009B3E` / `0x3E9B`, Metal 3, 1536 MB VRAM) |
| 屏幕 | AUO `B133QAN02.0` 13.3" 2560 × 1600 @ 60Hz eDP (HiDPI 1280 × 800) |
| 硬盘 | WD PC SN730 512GB NVMe SSD（搭配 `NVMeFix`） |
| 网卡 / 蓝牙 | 原装 Intel AX201 CNVi (Wi-Fi 6 `802.11ax` + USB Bluetooth `0x8087:0x0026`) |
| 声卡 | Realtek ALC257 (`alcid=100`) |
| 触控板 | I2C HID 触控板 (`VoodooI2C` + `VoodooI2CHID`) |
| 系统版本 | **macOS 15.8.3 Sequoia (24H241)** & 向下兼容 **macOS 13 Ventura** |
| 引导版本 | **OpenCore 1.0.8** (`ocvalidate` 零报错) |
| SMBIOS | `MacBookPro15,4`（发布版已脱敏，使用前请自行生成三码） |

---

## 二、功能支持情况

| 功能模块 | 状态 | 说明 |
|---|---|---|
| 核显硬件加速 (Metal 3) | ✅ 正常 | `00009B3E / 9B3E0000` + `AAPL,GfxYTile`，彻底解决 macOS 15 开机登录界面花屏 |
| 2560×1600 HiDPI & 亮度调节 | ✅ 正常 | 自动亮度 (`SMCLightSensor`) 与键盘亮度快捷键 (`BrightnessKeys`) 正常 |
| 原装 Intel AX201 Wi-Fi | ✅ 正常 | 双内核方案：`AirportItlwm-Sequoia` (`laobamac/itlwm` v2.4.0) 原生 Wi-Fi 6 (`itlwm_he=1`)，免 OCLP |
| 原装 Intel 蓝牙 | ✅ 正常 | `IntelBluetoothFirmware 2.5.0` + Dortania `IntelBTPatcher 2.5.0` + `BlueToolFixup 2.7.2` |
| 扬声器 / 耳机 / 麦克风 | ✅ 正常 | `AppleALC 1.9.8` + `alcid=100` |
| I2C 触控板 & 键盘 | ✅ 正常 | 多指手势、`VoodooI2C 2.9.1`、`VoodooPS2Controller 2.3.7` |
| 电池电量 & CPU 变频 | ✅ 正常 | `SMCBatteryManager` + `ECEnabler` + `CPUFriend`（最低频 800 MHz） |
| 睡眠 & 深度休眠 | ✅ 正常 | 插电 `Deep Idle` 秒醒，拔电 `hibernatemode=25` S4 写盘深度休眠（唤醒约 1.7s） |
| USB 端口定制 | ✅ 正常 | `SSDT-ACPI-USB-XHUB-PRO13.aml`（内置蓝牙标记为 `Internal 255`） |
| SIP / 内置网卡 `en0` | ✅ 正常 | 保持 SIP 开启、`IOBuiltin=Yes`，iCloud / App Store 正常 |
| AirDrop / 连续互通 | ⚠️ 限制 | Intel 网卡硬件限制，完整双向 AirDrop 需更换博通/白果网卡（macOS 14+ 需配合 OCLP） |

---

## 三、核心驱动列表 (Kexts)

| 驱动 | 版本 | 作用 |
|---|---|---|
| `Lilu.kext` | 1.7.2 | 核心内核补丁框架 |
| `VirtualSMC.kext` + `SMCProcessor` / `SMCBatteryManager` / `SMCLightSensor` | 1.3.8 | SMC 模拟、CPU/电池/光线传感器 |
| `WhateverGreen.kext` | 1.7.1 | Intel 核显与背光驱动修补 |
| `AppleALC.kext` | 1.9.8 | Realtek ALC257 声卡驱动 (`alcid=100`) |
| `AirportItlwm-Sequoia.kext` | 2.4.0 | macOS 15 原生 Wi-Fi (`MinKernel=24.2.0`，来自 `laobamac/itlwm`) |
| `AirportItlwm-Ventura.kext` | 2.3.0 | macOS 13 兼容 Wi-Fi (`22.0.0 ~ 22.99.99`) |
| `itlwm.kext` | 2.3.0 | 备用驱动（默认关闭，配合 HeliPort 可随时切换） |
| `IntelBluetoothFirmware.kext` | 2.5.0 | Intel 蓝牙固件加载 |
| `IntelBTPatcher.kext` | 2.5.0 | 修复 macOS 15 Sequoia 蓝牙 HCI 初始化（Dortania 构建） |
| `BlueToolFixup.kext` | 2.7.2 | 蓝牙协议栈修补（已移除旧版 `MaxKernel=22.7.0` 限制） |
| `VoodooI2C.kext` + `VoodooI2CHID.kext` | 2.9.1 / 1.0 | I2C 触控板（内置 `VoodooInput 1.1.6` / `VoodooGPIO 1.1`） |
| `VoodooPS2Controller.kext` | 2.3.7 | 内置键盘驱动 |
| `BrightnessKeys.kext` | 1.0.4 | 屏幕亮度快捷键 |
| `ECEnabler.kext` | 1.0.6 | 免拆分读取超长 EC 电池字段 |
| `HibernationFixup.kext` | 1.5.4 | 配合 `hbfx-ahbm=7` 实现拔电自动 S4 深度休眠 |
| `NVMeFix.kext` | 1.1.3 | 第三方 NVMe 固态电源管理与节能优化 |
| `CPUFriend.kext` + `CPUFriendDataProvider.kext` | 1.3.0 / 1.0.1 | 基于 macOS 15.8.3 `MacBookPro15,4` 电源表生成，LFM 降至 800 MHz |

---

## 四、快速安装与使用步骤

1. **备份当前可用的 EFI**（强烈建议同时准备一个可引导的备用 U 盘）。
2. 前往 [Releases](https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/releases) 下载最新成品包（或直接下载本仓库的 `EFI` 文件夹）。
3. **生成并填写你自己的三码（必须！）**：
   - 使用 [OCAuxiliaryTools](https://github.com/ic005k/OCAuxiliaryTools) 或 [ProperTree](https://github.com/corpnewt/ProperTree) 打开 `EFI/OC/config.plist`；
   - 在 `PlatformInfo -> Generic` 中为 `MacBookPro15,4` 重新生成 `MLB`、`SystemSerialNumber`、`SystemUUID` 与 `ROM`（本仓库已清空脱敏）；
   - **切勿使用老版本 OpenCore Configurator 编辑 OC 1.0.8 配置文件**，会导致结构损坏或无法引导。
4. 将配置好的 `EFI` 复制到硬盘 EFI 分区，重启并在 OpenCore 菜单中执行一次 **Reset NVRAM**。
5. **一键配置小新 Pro 13 推荐电源管理策略**（开启拔电 S4 深度休眠、插电浅睡秒醒）：
   ```bash
   sudo bash scripts/setup_pmset.sh
   ```
6. 确认一切稳定后，如需开机直进系统不显示菜单，可在 `Misc -> Boot` 中将 `ShowPicker` 改为 `False`、`Timeout` 改为 `0`（后续需要进菜单时开机按住 `Esc` 或 `Option` 即可呼出）。

---

## 五、macOS 15.8.3 Sequoia 升级实战避坑指南

这部分总结了从 **macOS 13.7.8 Ventura** 升级到 **macOS 15.8.3 Sequoia** 全过程中踩过并彻底解决的关键问题：

### 1. 升级 macOS 15 前必须检查的 OpenCore 配置
- **`Misc -> Security -> SecureBootModel = Disabled`**：否则 macOS 14/15 安装与 OTA 升级阶段会卡死或报错。
- **`Kernel -> Quirks -> DisableLinkeditJettison = True`**：搭配新版 `Lilu 1.7.2` 必须开启，否则 `ocvalidate 1.0.8` 报错。
- **`UEFI -> Output -> ClearScreenOnModeSwitch = False`**：使用 `TextRenderer = BuiltinGraphics` 时必须关闭。
- **`PlatformInfo -> Generic -> ProcessorType = 0`**：让系统自动识别 `Quad-Core Intel Core i5`。
- **升级报错 `SUErrorDomain Code=311`（安装所选更新失败）**：通常是「系统设置」重复触发更新事务冲突，若 `/Applications/Install macOS Sequoia.app` 已下载完成，直接双击该安装器升级即可一次通过。

### 2. 原装 Intel AX201 在 macOS 15 下免 OCLP 原生 Wi-Fi + 蓝牙
- **Wi-Fi 双内核方案**：`AirportItlwm-Ventura.kext` 限制 `22.0.0 ~ 22.99.99`，`AirportItlwm-Sequoia.kext`（`laobamac/itlwm` v2.4.0-alpha）限制 `MinKernel = 24.2.0`，升完系统无缝自动接管原生 Wi-Fi 菜单，配合 `boot-args` 加入 `itlwm_he=1` 可直接握手 **802.11ax (Wi-Fi 6)**。
- **蓝牙修复**：
  - 升级 `IntelBluetoothFirmware 2.5.0`、`BlueToolFixup 2.7.2`（务必清空旧配置里残留的 `MaxKernel = 22.7.0`，否则 macOS 15 不会加载！）；
  - 加入 Dortania 最新构建的 `IntelBTPatcher 2.5.0` 修复 Sequoia HCI 蓝牙初始化；
  - 在 `NVRAM -> Add -> 7C436110-AB2A-4BBB-A880-FE41995C9F82` 注入 `bluetoothExternalDongleFailed = <00>` 与 `bluetoothInternalControllerInfo = <00*14>`。

### 3. 彻底解决升级 macOS 15 后「开机进登录界面持续花屏」
- **现象**：冷启动进入 macOS 15 登录界面持续花屏，关闭屏幕再开启后立刻恢复正常，未外接显示器。
- **根因**：旧配置使用 `AAPL,ig-platform-id = 0400A53E` / `device-id = A53E0000`（Iris Plus 655，带 eDRAM，`ioreg` 中出现 `DisplaySurfaceInEDRAM=2 / EdramSWModeInED=1`），而 **i5-10210U GT2 硬件并无 eDRAM**，在 macOS 15 冷启动初始化 2560×1600 eDP 面板时发生帧缓冲错乱。
- **解决**：
  - 将 `DeviceProperties -> PciRoot(0x0)/Pci(0x2,0x0)` 切换为无 eDRAM 的 **`AAPL,ig-platform-id = 00009B3E`** + **`device-id = 9B3E0000`**；
  - 保留 **`AAPL,GfxYTile = 01000000`**（防高分屏花屏/横纹）与 `-igfxblr`；
  - 切换后冷启动进登录界面完全不再花屏，Metal 3 / 1536 MB VRAM / 2560×1600 HiDPI / 自动亮度全部正常。

### 4. 小新 Pro 13 深度睡眠（AOAC + S4 `hibernatemode 25`）要点
- 小新 Pro 13 硬件为现代待机（AOAC / S0ix），**不支持传统 S3**，拔电低功耗睡眠依赖 `HibernationFixup` + `hbfx-ahbm=7`（开启自动休眠 + 合盖 + 拔电触发）+ 电池模式 `hibernatemode 25` + `standbydelay 120`。
- 若遇到无法进入深度休眠，用 `pmset -g assertions` 重点排查：
  - 是否正连着「屏幕共享」（`screensharingd` 持有 `PreventSystemSleep` 会强行把睡眠降级为 `DarkWake`）；
  - USB 口是否插着外置 U 盘 / 移动硬盘（`ExternalMedia` 锁会阻止降级到 S4 写盘休眠）；
  - 拔电测试睡眠时请等待 **20~30 秒**（等待 15 秒 `darkwakelinger` 结束并完成内存写盘）。

---

## 六、常见问题 (FAQ)

<details>
<summary><b>Q1：支持 2020 款或者 i7-10710U 版本的小新 Pro 13 吗？</b></summary>

同属 Comet Lake-U 平台，大部分驱动与 ACPI 通用。若 `i7-10710U` 使用 `00009B3E` 遇到显示异常，可将 `DeviceProperties -> PciRoot(0x0)/Pci(0x2,0x0)` 中的 `AAPL,ig-platform-id` / `device-id` 调整为 `0500A53E / A53E0000` 或 `0500A63E / A63E0000` 测试，并建议用自己的机型电源表重新生成 `CPUFriendDataProvider.kext`。
</details>

<details>
<summary><b>Q2：升级到 macOS 15 后原装 Intel AX201 需要打 OCLP 补丁吗？</b></summary>

不需要！本 EFI 使用 `laobamac/itlwm` 的 `AirportItlwm-Sequoia.kext`（v2.4.0），可以保持 SIP 开启、免 OCLP 直接使用系统原生 Wi-Fi 菜单并支持 Wi-Fi 6 (`802.11ax`)。如果某些特定版本遇到波动，也可以在 `config.plist` 中禁用 `AirportItlwm-Sequoia.kext`、启用已预置的 `itlwm.kext` 配合 HeliPort 使用。
</details>

<details>
<summary><b>Q3：关于本机显卡显示为 Intel HD Graphics CFL CRB 正常吗？</b></summary>

完全正常！这是 `0x3E9B` 的默认显示名称，Metal 3 和 1536 MB 动态显存均已满血加速。如果你强迫症想改成 `Intel UHD Graphics 630`，在 `DeviceProperties -> PciRoot(0x0)/Pci(0x2,0x0)` 新增 String 类型键 `model` = `Intel UHD Graphics 630` 即可。
</details>

<details>
<summary><b>Q4：更新日志在哪看？</b></summary>

完整版本变更记录请查看 [Changelog.md](Changelog.md)。
</details>

---

## 七、参考与致谢

- [daliansky/XiaoXinPro-13-hackintosh](https://github.com/daliansky/XiaoXinPro-13-hackintosh)（宪武 & 黑果小兵）
- [lovesakuratears/XiaoXinPro13_hackintosh_OC](https://github.com/lovesakuratears/XiaoXinPro13_hackintosh_OC)
- [Acidanthera](https://github.com/acidanthera)（OpenCore / Lilu / VirtualSMC / WhateverGreen / AppleALC / HibernationFixup / NVMeFix / CPUFriend）
- [laobamac/itlwm](https://github.com/laobamac/itlwm) & [OpenIntelWireless](https://github.com/OpenIntelWireless)
- [OCAuxiliaryTools](https://github.com/ic005k/OCAuxiliaryTools)

---

<p align="center">
  如果这个项目帮你顺利升上 <b>macOS 15 Sequoia</b> 或解决了开机花屏 / 蓝牙 / 睡眠难题，欢迎点一颗 ⭐ <b>Star</b>，也欢迎提 Issue 交流分享你的机型实测反馈！
</p>
