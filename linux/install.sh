#!/usr/bin/env bash
# 創音 TronIn — Linux 一行安裝 / 更新
#
#   curl -fsSL https://raw.githubusercontent.com/pct/tronin/master/linux/install.sh | bash
#
# 做的事 (全部公開在這個檔案裡):
#   1. 判斷 Ubuntu/Debian 或 Arch、amd64 或 arm64
#   2. 從 GitHub pct/tronin 下載最新的 Linux 版, 用同一版的 PKGBUILD 裡的 sha256 驗證檔案
#   3. Ubuntu: sudo apt install ./tronin_<版本>_<架構>.deb   Arch: makepkg -si
#   4. GNOME: 把創音加進輸入來源 (不會移除你原本的)
#      Sway / Hyprland: 先問你, 同意才在設定檔加一行 tronin-wayland
# 重跑同一行 = 更新到最新版。不收集任何資料, 只連 github.com。
#
# 原始檔在創音的開發 repo: Scripts/linux_install.sh (發佈時複製到 pct/tronin 的 linux/install.sh)

set -euo pipefail

main() {
  local REPO="pct/tronin"

  say()  { printf '\033[1m==> %s\033[0m\n' "$*"; }
  warn() { printf '\033[33m! %s\033[0m\n' "$*" >&2; }
  die()  { printf '\033[31m✗ %s\033[0m\n' "$*" >&2; exit 1; }
  # 用 curl | bash 執行時 stdin 是腳本本身, 問問題要從終端機讀
  ask() {
    local a=""
    if [ -r /dev/tty ]; then read -r -p "$1 [Y/n] " a < /dev/tty || a="n"; else return 1; fi
    case "$a" in ""|y|Y|yes) return 0 ;; *) return 1 ;; esac
  }

  [ "$(id -u)" -ne 0 ] || die "請不要用 root 或 sudo 執行, 需要時腳本會自己問 sudo 密碼"
  command -v curl >/dev/null || die "需要 curl"

  # ---- 系統與架構 ----
  local family="" arch=""
  if command -v apt-get >/dev/null && command -v dpkg >/dev/null; then family="deb"
  elif command -v pacman >/dev/null; then family="arch"
  else die "目前只支援 Ubuntu/Debian 和 Arch"; fi
  case "$(uname -m)" in
    x86_64|amd64)  arch="amd64" ;;
    aarch64|arm64) arch="arm64" ;;
    *) die "不支援的 CPU: $(uname -m)" ;;
  esac

  # ---- 最新的 Linux 版 (tag 是 linux-vX.Y.Z, 標成 pre-release) ----
  say "查詢最新版本"
  local tag
  tag=$(curl -fsSL "https://api.github.com/repos/$REPO/releases?per_page=50" \
        | grep -o '"tag_name": *"linux-v[0-9][0-9.]*"' | grep -o 'linux-v[0-9.]*' | sort -V | tail -n1 || true)
  [ -n "$tag" ] || die "查不到最新版本 (GitHub 連不上, 或一小時內查太多次), 請稍後再試"
  local ver="${tag#linux-v}" base="https://github.com/$REPO/releases/download/$tag"
  local deb="tronin_${ver}_${arch}.deb"

  local have=""
  if [ "$family" = "deb" ]; then have=$(dpkg-query -W -f='${Version}' tronin 2>/dev/null || true)
  else have=$(pacman -Q tronin-bin 2>/dev/null | awk '{print $2}' | sed 's/-[0-9]*$//' || true); fi
  if [ "$have" = "$ver" ]; then
    say "已經是最新版 $ver"
  else
    tmp=$(mktemp -d); chmod 755 "$tmp"   # 755: apt 的 _apt 使用者要讀得到 (tmp 刻意不用 local: EXIT 時還要讀得到)
    trap 'rm -rf "$tmp"' EXIT
    say "下載創音 $ver ($arch)"
    curl -fL --progress-bar -o "$tmp/PKGBUILD" "$base/PKGBUILD"
    curl -fL --progress-bar -o "$tmp/$deb" "$base/$deb"

    # 驗證: PKGBUILD 裡記著兩個 .deb 的 sha256
    local key want got
    [ "$arch" = "amd64" ] && key="sha256sums_x86_64" || key="sha256sums_aarch64"
    want=$(grep "^$key=" "$tmp/PKGBUILD" | grep -o '[0-9a-f]\{64\}' || true)
    got=$(sha256sum "$tmp/$deb" | cut -d' ' -f1)
    [ -n "$want" ] && [ "$want" = "$got" ] || die "檔案驗證失敗 (sha256 不符), 已停止安裝"
    say "檔案驗證通過"

    if [ "$family" = "deb" ]; then
      say "安裝 (需要 sudo 密碼)"
      sudo apt-get install -y "$tmp/$deb"
    else
      say "安裝 (需要 sudo 密碼)"
      pacman -Qq base-devel >/dev/null 2>&1 || sudo pacman -Syu --needed --noconfirm base-devel
      (cd "$tmp" && makepkg -si --noconfirm)
    fi
  fi

  # ---- 桌面設定 ----
  local desk="${XDG_CURRENT_DESKTOP:-}"
  if [ -n "${SWAYSOCK:-}" ] || [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] || [[ "$desk" =~ sway|Hyprland ]]; then
    local conf line
    if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] || [[ "$desk" =~ Hyprland ]]; then
      conf="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hyprland.conf"; line="exec-once = tronin-wayland"
    else
      conf="${XDG_CONFIG_HOME:-$HOME/.config}/sway/config"; line="exec tronin-wayland"
    fi
    if [ "$family" = "arch" ] && ! fc-list :lang=zh-tw 2>/dev/null | grep -q .; then
      ask "選字窗需要中文字型, 要安裝 noto-fonts-cjk 嗎?" && sudo pacman -S --needed --noconfirm noto-fonts-cjk
    fi
    if [ -f "$conf" ] && grep -q "tronin-wayland" "$conf"; then
      say "設定檔已經有 tronin-wayland"
    elif ask "要在 $conf 加一行「$line」嗎?"; then
      mkdir -p "$(dirname "$conf")"
      printf '\n# 創音輸入法\n%s\n' "$line" >> "$conf"
      say "已加入。請先關掉 Fcitx5 等其他輸入法, 再登出登入一次"
    else
      warn "請自己在 $conf 加上: $line"
    fi
  elif command -v gsettings >/dev/null && gsettings list-schemas 2>/dev/null | grep -qx org.gnome.desktop.input-sources; then
    local cur; cur=$(gsettings get org.gnome.desktop.input-sources sources)
    if [[ "$cur" == *"'tronin'"* ]]; then
      say "創音已經在輸入來源裡"
    else
      local new
      if [[ "$cur" == *"[]"* ]]; then new="[('xkb', 'us'), ('ibus', 'tronin')]"; else new="${cur%]*}, ('ibus', 'tronin')]"; fi
      new="${new#@a(ss) }"
      gsettings set org.gnome.desktop.input-sources sources "$new" && say "已把創音加進輸入來源"
    fi
  else
    warn "沒偵測到 GNOME / Sway / Hyprland, 請到桌面的輸入法設定裡加入「創音 TronIn」"
  fi

  echo
  say "完成! 第一次安裝請登出再登入一次, 之後按 Super + 空白鍵 切到創音"
  echo "   教學: https://tronin.1tron.ai/guide/linux"
  echo "   更新: 再跑一次同一行指令"
}

main "$@"
