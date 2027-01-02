#!/bin/bash

# --- Neovim ---
alias vv="VIMRUNTIME=$HOME/neovim/runtime NVIM_APPNAME=nvim $HOME/neovim/build/bin/nvim"
alias v="nvim"
alias sv="sudo nvim"

# --- Git / Tools ---
alias lg="lazygit"

# --- UV ecosystem (safe to define even if uv is missing) ---
alias dbt='uv run dbt'
alias rp='uv run python'
alias mf='uv run mf'

# управление debezium-коннекторами
alias jikkou='docker compose run --rm jikkou'

# docker compose
alias docker-compose='docker compose'

# yazi
function yz() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ -d "$cwd" ]; then
		cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Выбор копировальщика по окружению
clip_cmd() {
  if grep -qi microsoft /proc/version 2>/dev/null; then
    # 1. WSL: буфер Windows через win32yank (UTF-8 из коробки)
    if command -v win32yank.exe >/dev/null 2>&1; then
      win32yank.exe -i --crlf
    elif command -v clip.exe >/dev/null 2>&1; then
      # запасной вариант: clip.exe ждёт CP1251
      iconv -f utf-8 -t cp1251 | /mnt/c/Windows/System32/clip.exe
    else
      echo "y: буфер обмена не найден (win32yank.exe / clip.exe)" >&2
      return 1
    fi
  elif [ "$(uname)" = "Darwin" ]; then
    # 2. macOS: встроенный pbcopy
    pbcopy
  elif [ -n "$WAYLAND_DISPLAY" ] && command -v wl-copy >/dev/null 2>&1; then
    # 3. Wayland: wl-clipboard
    wl-copy
  elif [ -n "$DISPLAY" ] && command -v xclip >/dev/null 2>&1; then
    # 4. X11: xclip или xsel
    xclip -selection clipboard
  elif [ -n "$DISPLAY" ] && command -v xsel >/dev/null 2>&1; then
    xsel --clipboard --input
  else
    echo "y: не найден буфер обмена для этого окружения" >&2
    return 1
  fi
}

# y <файлы> — копировать файлы с заголовками; данные из пайпа — без заголовков
# глоб-квалификатор (фильтр типа)
# (.)    →  только обычные файлы (regular files)
# (/)    →  только директории
# (@)    →  только симлинки
# (*)    →  только исполняемые файлы
#
# Примеры
# только *.json файлы, рекурсивно
# ls monitoring/**/*.json
#
# только директории (полезно для создания папок)
# mkdir -p backup/**/*.json(:h)   # (:h) = dirname, тоже квалификатор
#
# файлы, изменённые за последние 7 дней
# ls **/*(.mh-7)
#
# только симлинки на верхнем уровне
# ls *(@)
y() {
  if [ $# -gt 0 ]; then
    awk 'FNR==1 {print "\n==>", FILENAME, "<==\n"} 1' "$@" | clip_cmd
  elif [ ! -t 0 ]; then
    clip_cmd
  else
    echo "usage: y <file...> | команда | y" >&2
    return 1
  fi
}
