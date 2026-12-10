# Lenovo XiaoXin Pro 13 / IdeaPad S540-13IML Hackintosh EFI — OpenCore 1.0.8 & macOS 15.8.3 Sequoia

### Intel i5-10210U (Comet Lake-U) · Native AX201 Wi-Fi 6 & Bluetooth (No OCLP) · Anti-Glitch Fixed  |  [中文说明](README.md)

<p align="center">
  <a href="https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/stargazers"><img src="https://img.shields.io/github/stars/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC?style=flat-square&color=f59e0b" alt="GitHub Stars" /></a>
  <a href="https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/releases"><img src="https://img.shields.io/github/v/release/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC?style=flat-square&color=2563eb" alt="Latest Release" /></a>
  <img src="https://img.shields.io/badge/OpenCore-1.0.8-0ea5e9?style=flat-square" alt="OpenCore 1.0.8" />
  <img src="https://img.shields.io/badge/macOS-15.8.3%20Sequoia-16a34a?style=flat-square" alt="macOS 15.8.3 Sequoia" />
  <img src="https://img.shields.io/badge/Intel%20AX201-Wi--Fi%206%20%2B%20BT%20(No%20OCLP)-10b981?style=flat-square" alt="Intel AX201" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-64748b?style=flat-square" alt="MIT License" /></a>
</p>

> **If this EFI or guide saves you hours of troubleshooting, please consider giving the repo a ⭐ Star!**

Battle-tested **OpenCore 1.0.8** EFI and complete upgrade guide for **Lenovo XiaoXin Pro 13 / IdeaPad S540-13IML (2019/2020 Intel, tested on i5-10210U)** running **macOS 15.8.3 Sequoia (Build 24H241)**, cleanly upgraded from macOS 13 Ventura with SIP enabled and **no OCLP patches required**.

See [Changelog.md](Changelog.md) for version history and [README.md](README.md) for the full Chinese walkthrough.

---

## Preview

<p align="center">
  <img src="assets/about-this-mac.png" width="300" alt="About This Mac - macOS Sequoia 15.8.3" />
</p>

---

## Tested Hardware

- **Laptop**: Lenovo XiaoXin Pro 13 / IdeaPad S540-13IML (2019/2020 Comet Lake-U)
- **CPU**: Intel Core i5-10210U (4C/8T, GT2, no eDRAM)
- **iGPU**: Intel UHD Graphics (`AAPL,ig-platform-id = 00009B3E`, `device-id = 9B3E0000`, Metal 3, 1536 MB VRAM)
- **Display**: AUO `B133QAN02.0` 13.3" 2560 × 1600 @ 60Hz eDP (HiDPI 1280 × 800)
- **SSD**: WD PC SN730 512GB NVMe (`NVMeFix 1.1.3`)
- **Wi-Fi / BT**: Intel AX201 CNVi (`AirportItlwm-Sequoia` v2.4.0 with `itlwm_he=1` 802.11ax + `IntelBluetoothFirmware 2.5.0` + `IntelBTPatcher 2.5.0` + `BlueToolFixup 2.7.2`)
- **Audio**: Realtek ALC257 (`AppleALC 1.9.8`, `alcid=100`)
- **Trackpad**: I2C HID (`VoodooI2C 2.9.1` + `VoodooI2CHID`)
- **SMBIOS**: `MacBookPro15,4` (sanitized placeholders in `config.plist`)

---

## Quick Start

1. Back up your current working EFI and keep a rescue USB flash drive ready.
2. Download the ready-to-use archive from [Releases](https://github.com/evan-zhou-888/XiaoXinPro13-Hackintosh-Sequoia-OC/releases) (or clone this repo).
3. Generate your own `MacBookPro15,4` SMBIOS (`MLB`, `SystemSerialNumber`, `SystemUUID`, `ROM`) in `EFI/OC/config.plist` using [OCAuxiliaryTools](https://github.com/ic005k/OCAuxiliaryTools) or [ProperTree](https://github.com/corpnewt/ProperTree). **Do not use outdated OpenCore Configurator versions.**
4. Copy `EFI` to your disk's EFI partition, reboot, and run **Reset NVRAM** once from the OpenCore picker.
5. Apply the recommended XiaoXin Pro 13 / IdeaPad S540-13IML AOAC power management settings (battery S4 `hibernatemode=25` + AC Deep Idle):
   ```bash
   sudo bash scripts/setup_pmset.sh
   ```

---

## Key macOS 15.8.3 Fixes Included

- **Persistent login-screen garbling fixed**: Switched i5-10210U from `0400A53E` (Iris Plus 655 with eDRAM) to `00009B3E / 9B3E0000` (no eDRAM) + `AAPL,GfxYTile = 01000000`.
- **Native Intel AX201 Wi-Fi 6 & Bluetooth on Sequoia (no OCLP, SIP intact)**: Dual-kernel `AirportItlwm-Ventura` (macOS 13) + `AirportItlwm-Sequoia` (macOS 15.2+, `itlwm_he=1`), plus Dortania `IntelBTPatcher 2.5.0` and `BlueToolFixup 2.7.2` with old `MaxKernel` cleared.
- **CPU & NVMe power optimization**: `NVMeFix 1.1.3` + `CPUFriend 1.3.0` (`CPUFriendDataProvider` generated from macOS 15.8.3 `MacBookPro15,4` profile with 800 MHz LFM).
- **AOAC S4 Deep Sleep**: `HibernationFixup 1.5.4` + `hbfx-ahbm=7 hbfx-patch-pci=XHC` + battery `hibernatemode 25` (`standbydelay 120s`, ~1.7s wake).

---

## Credits

- [daliansky/XiaoXinPro-13-hackintosh](https://github.com/daliansky/XiaoXinPro-13-hackintosh)
- [lovesakuratears/XiaoXinPro13_hackintosh_OC](https://github.com/lovesakuratears/XiaoXinPro13_hackintosh_OC)
- [Acidanthera](https://github.com/acidanthera) · [laobamac/itlwm](https://github.com/laobamac/itlwm) · [OpenIntelWireless](https://github.com/OpenIntelWireless)
