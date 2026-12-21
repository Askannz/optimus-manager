#! /bin/bash


kwinDrmDevices() {
	local card
	local nv=()
	local rest=()

	for card in /dev/dri/card*; do
		if [[ "$(readlink "/sys/class/drm/${card##*/}/device/driver")" == */nvidia ]]; then
			nv+=("${card}")
		else
			rest+=("${card}")
		fi
	done

	local all; all=("${nv[@]}" "${rest[@]}")
	local IFS; IFS=":"

	printf "%s" "${all[*]}"
}


if [[ "${XDG_SESSION_TYPE}" == "wayland" ]] && [[ -d "/sys/module/nvidia" ]]; then
	export __NV_PRIME_RENDER_OFFLOAD=1
	export __GLX_VENDOR_LIBRARY_NAME="nvidia"
	export __VK_LAYER_NV_optimus="NVIDIA_only"
	export VK_ICD_FILENAMES="/usr/share/vulkan/icd.d/nvidia_icd.json"
	export KWIN_DRM_DEVICES="$(kwinDrmDevices)"
fi


unset -f kwinDrmDevices
