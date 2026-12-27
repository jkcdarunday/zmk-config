#!/bin/bash
set -e

overlay_args=()
if [[ ${ZMK_WIRELESS:-0} == 1 ]]; then
  overlay_args=(-DEXTRA_DTC_OVERLAY_FILE="${PWD}/config/sofle_choc_wireless.overlay")
fi

west build -p=always -s zmk/app -d build/left -b nice_nano//zmk -S studio-rpc-usb-uart -- -DZMK_CONFIG="${PWD}/config" -DSHIELD="sofle_left" -DCONFIG_ZMK_STUDIO=y "${overlay_args[@]}"
cp build/left/zephyr/zmk.uf2 "./output/left.uf2"

west build -p=always -s zmk/app -d build/right -b nice_nano//zmk -- -DZMK_CONFIG="${PWD}/config" -DSHIELD="sofle_right" "${overlay_args[@]}"
cp build/right/zephyr/zmk.uf2 "./output/right.uf2"

west build -p=always -s zmk/app -d build/reset -b nice_nano//zmk -- -DZMK_CONFIG="${PWD}/config" -DSHIELD="settings_reset"
cp build/reset/zephyr/zmk.uf2 "./output/reset.uf2"
