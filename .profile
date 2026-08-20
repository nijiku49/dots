if test -z "${XDG_RUNTIME_DIR}"; then
	export XDG_RUNTIME_DIR=/run/user/$(id -ru)
fi

if test -d "${XDG_RUNTIME_DIR}"; then
	perms="(stat -c '%a %u' "${XDG_RUNTIME_DIR}")"
	if [ "${perms}" != "700 $(id -ru)" ]; then
		unset XDG_RUNTIME_DIR
		echo "xdg warning!"
	fi
else
	mkdir -p "${XDG_RUNTIME_DIR}"
	chmod 0700 "${XDG_RUNTIME_DIR}"
fi

export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATE_HOME="${HOME}/.local/share"
export XDG_STATE_HOME="${HOME}/.local/state"

doas brightnessctl set 95% >/dev/null 2>&1
dbus-run-session sway
