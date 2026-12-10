# Changelog

## v1.0.0 (2026-12-10) — OpenCore 1.0.8 & macOS 15.8.3 Sequoia

### 引导与系统升级
- 升级 OpenCore 至 **1.0.8**，通过 `ocvalidate 1.0.8` 零报错校验。
- 实测由 macOS 13.7.8 Ventura 平滑升级并稳定运行 **macOS 15.8.3 Sequoia (Build 24H241)**。
- 设置 `SecureBootModel = Disabled`、`DisableLinkeditJettison = True`、`ClearScreenOnModeSwitch = False`、`ProcessorType = 0`。

### 驱动全面更新
- 核心与传感器：`Lilu 1.7.2`、`VirtualSMC 1.3.8`（含 `SMCProcessor` / `SMCBatteryManager` / `SMCLightSensor`）、`WhateverGreen 1.7.1`、`AppleALC 1.9.8`、`ECEnabler 1.0.6`、`HibernationFixup 1.5.4`。
- 输入设备：`VoodooI2C 2.9.1`（`VoodooInput 1.1.6` / `VoodooGPIO 1.1`）+ `VoodooI2CHID 1.0`、`VoodooPS2Controller 2.3.7`、`BrightnessKeys 1.0.4`。
- 原装 Intel AX201 双内核 Wi-Fi 方案：
  - macOS 13：`AirportItlwm-Ventura.kext` v2.3.0 (`22.0.0 ~ 22.99.99`)
  - macOS 15：`AirportItlwm-Sequoia.kext` v2.4.0 (`MinKernel=24.2.0`, `laobamac/itlwm`)，加入 `itlwm_he=1` 启用 Wi-Fi 6 (`802.11ax`)
  - 保留 `itlwm.kext` v2.3.0 作为禁用备用项
- 蓝牙修复：`IntelBluetoothFirmware 2.5.0` + Dortania `IntelBTPatcher 2.5.0` + `BlueToolFixup 2.7.2`（清除旧 `MaxKernel=22.7.0` 限制，补充 NVRAM 蓝牙参数）。
- 新增功耗优化驱动：`NVMeFix 1.1.3`、`CPUFriend 1.3.0` + 基于 macOS 15.8.3 `MacBookPro15,4` 生成的 `CPUFriendDataProvider.kext`（LFM 800 MHz）。

### 关键问题修复
- **修复 macOS 15 开机进入登录界面持续花屏**：针对 i5-10210U（GT2 无 eDRAM）将核显从 `0400A53E / A53E0000` 切换为 `00009B3E / 9B3E0000`，并启用 `AAPL,GfxYTile = 01000000`。
- **电源管理脚本**：新增 `scripts/setup_pmset.sh`，适配小新 Pro 13 AOAC 机型（电池 `hibernatemode 25` + `standbydelay 120s` S4 深度休眠，插电 `hibernatemode 0` Deep Idle）。
- **脱敏发布**：清空 `PlatformInfo -> Generic` 个人三码与 ROM，默认开启 `ShowPicker = True`（`Timeout = 5`）便于新用户引导与重置 NVRAM。
