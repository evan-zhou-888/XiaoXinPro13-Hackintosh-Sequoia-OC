#!/bin/bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "请使用 sudo 运行：sudo bash scripts/setup_pmset.sh"
  exit 1
fi

echo "配置联想小新 Pro 13 (AOAC) 推荐电源管理策略..."

# 电池模式：5 分钟息屏、10 分钟休眠，使用 hibernatemode 25 + standbydelay 120s
# 配合 HibernationFixup.kext (hbfx-ahbm=7) 在拔电休眠时进入 S4 写盘深度休眠，杜绝 AOAC 掉电发热
pmset -b displaysleep 5 sleep 10 disksleep 10 hibernatemode 25 standby 1 standbydelayhigh 120 standbydelaylow 120 highstandbythreshold 30 powernap 0 tcpkeepalive 0 proximitywake 0

# 插电模式：10 分钟息屏、不自动休眠、hibernatemode 0 保持 Deep Idle 秒醒，关闭网络唤醒防暗唤醒
pmset -c displaysleep 10 sleep 0 disksleep 10 hibernatemode 0 standby 0 womp 0 powernap 0 tcpkeepalive 0 proximitywake 0

echo ""
echo "当前电源配置（pmset -g custom）："
pmset -g custom
