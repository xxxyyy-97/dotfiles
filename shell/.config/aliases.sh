#!/bin/bash

# --- Neovim ---
alias v="nvim"
alias vv="NVIM_APPNAME=kek nvim"
alias sv="sudo nvim"

# --- Git / Tools ---
alias lg="lazygit"

# --- UV ecosystem (safe to define even if uv is missing) ---
alias dbt='uv run dbt'
alias rp='uv run python'
alias mf='uv run mf'

# управление debezium-коннекторами
alias jikkou='docker compose run --rm jikkou'

# yazi
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ -d "$cwd" ]; then
		cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}
