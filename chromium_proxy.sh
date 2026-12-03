#!/bin/bash
# chromium_proxy.sh — 控制 Chromium 是否走代理
#
# 通过增删 ~/.config/chromium-flags.conf 中的代理旗标实现：
#   开启：--proxy-server=<地址>（地址取自 ~/.proxyrc，与终端代理同一来源）
#   关闭：--no-proxy-server（强制直连，不受系统代理影响）
# 其余旗标（如 --ozone-platform-hint=auto）原样保留。
#
# 用法：chromium_proxy.sh [on|off|toggle|status]   （默认 toggle）
# 注意：旗标仅在 Chromium 启动时读取，切换后需重启浏览器生效；
#       ~/.config/chromium-flags.conf 是指向 dotfiles 的软链，
#       切换会修改仓库文件，git status 会显示该变更。

set -euo pipefail

FLAGS_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/chromium-flags.conf"
PROXYRC="$HOME/.proxyrc"

# 从 ~/.proxyrc 读取代理地址（优先 https_proxy，其次 http_proxy）
get_proxy() {
    local proxy=""
    if [ -r "$PROXYRC" ]; then
        proxy="$(. "$PROXYRC"; echo "${https_proxy:-${http_proxy:-}}")"
    fi
    if [ -z "$proxy" ]; then
        echo "错误：无法从 $PROXYRC 获取代理地址" >&2
        return 1
    fi
    echo "$proxy"
}

# 当前是否开启（存在 --proxy-server= 行即视为开启）
is_on() {
    grep -qE '^--proxy-server=' "$FLAGS_FILE" 2>/dev/null
}

# 去掉代理相关旗标，保留其余内容
strip_proxy_flags() {
    grep -vE '^--proxy-server=|^--no-proxy-server$' "$FLAGS_FILE" 2>/dev/null || true
}

# 重写旗标文件：去除旧代理旗标后追加新行
write_flags() {    # $1：要追加的代理旗标行
    local tmp
    tmp="$(mktemp)"
    strip_proxy_flags > "$tmp"
    echo "$1" >> "$tmp"
    mkdir -p "$(dirname "$FLAGS_FILE")"
    cat "$tmp" > "$FLAGS_FILE"
    rm -f "$tmp"
    echo "--- $FLAGS_FILE ---"
    cat "$FLAGS_FILE"
}

set_on() {
    local proxy
    proxy="$(get_proxy)"
    write_flags "--proxy-server=$proxy"
    echo ">> 代理已开启（$proxy）。重启 Chromium 后生效。"
}

set_off() {
    write_flags "--no-proxy-server"
    echo ">> 代理已关闭（直连）。重启 Chromium 后生效。"
}

show_status() {
    local proxy
    if proxy="$(get_proxy)"; then
        if is_on; then
            echo "状态：开启 -- $(grep -E '^--proxy-server=' "$FLAGS_FILE" | head -1)"
        else
            echo "状态：关闭（直连；.proxyrc 中的代理为 $proxy）"
        fi
    fi
}

case "${1:-toggle}" in
    on)     set_on ;;
    off)    set_off ;;
    toggle) if is_on; then set_off; else set_on; fi ;;
    status) show_status ;;
    *)      echo "用法：${0##*/} [on|off|toggle|status]" >&2; exit 1 ;;
esac
