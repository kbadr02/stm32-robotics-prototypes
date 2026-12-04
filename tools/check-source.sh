#!/bin/sh
set -eu

case "${1:-}" in
    battery-monitor|ultrasonic-ranging) project=$1 ;;
    *) echo 'Choose battery-monitor or ultrasonic-ranging.' >&2; exit 2 ;;
esac

cd "$(dirname "$0")/../firmware/$project"
exec "${CC:-arm-none-eabi-gcc}" -std=gnu11 -mcpu=cortex-m4 -mthumb \
    -DSTM32F407xx -DUSE_HAL_DRIVER \
    -ICore/Inc -IDrivers/STM32F4xx_HAL_Driver/Inc \
    -IDrivers/STM32F4xx_HAL_Driver/Inc/Legacy -IDrivers/CMSIS/Include \
    -IDrivers/CMSIS/Device/ST/STM32F4xx/Include \
    -Werror=implicit-function-declaration -fsyntax-only Core/Src/main.c
