# STM32 robotics prototypes

I worked on two STM32F407 firmware prototypes and drew block diagrams for their control logic. I also developed a separate STM32F103 controller-board layout from supplied schematic sheets. The F407 programs target a development board. The F103 layout is a separate hardware project.

## Battery monitor and motor commands

The goal was to respond to falling battery voltage and let a button select a motor command. The analog-to-digital converter (ADC) turns a voltage into a number. My application compares that number with two thresholds, 2016 and 2172, then requests outputs from a timer that controls motor drive using pulse-width modulation (PWM). PWM varies how much of each cycle an output spends on.

The archived source has inconsistent PWM function and variable names and an unresolved GPIO pin name. The button cases also fall through into subsequent cases. Building the code, checking the voltage at each threshold, and verifying motor direction are still open. [Application code](firmware/battery-monitor/Core/Src/main.c) · [My block diagram](docs/battery-monitor.png)

## Ultrasonic ranging

The goal was to measure distance from the time it takes a sound pulse to travel to an object and back. The block diagram shows a timer-generated trigger and capture of the echo's rising and falling edges. The saved program toggles an output in software and attempts to convert two capture values to distance. A 1,166 µs echo would represent about 20 cm using its conversion factor of 58.3 µs/cm.

The trigger pin is undefined. The saved timer is configured as an encoder with rising-edge capture, and the trigger pulse width is uncontrolled. The calculation needs the start and end of the same echo and a known timer tick duration. The 20 cm example is a calculation, and measured range remains unverified. [Application code](firmware/ultrasonic-ranging/Core/Src/main.c) · [My block diagram](docs/ultrasonic-ranging.png)

## Robot controller PCB

![KiCad rendering of the STM32F103 controller layout](docs/robot-controller.png)

The supplied schematic connects the STM32F103 to a motor-control circuit, sensor headers, and programming and communication interfaces. My layout contains 47 component footprints, 340 routed track segments, and 16 vias. KiCad 9.0.1 reports 17 design-rule violations and 52 unconnected items. The board needs further routing before fabrication. [KiCad project](hardware/robot-controller/2025_04_STM32F103_RobotBrain.kicad_pro) · [Schematic](hardware/robot-controller/2025_04_STM32F103_RobotBrain.kicad_sch) · [PCB layout](hardware/robot-controller/2025_04_STM32F103_RobotBrain.kicad_pcb) · [Parts list](hardware/robot-controller/BOM)

## Reproduce the firmware source checks

Import either directory under [firmware](firmware) as an existing project in STM32CubeIDE. Each includes the CubeMX configuration, startup code, and ST driver sources. For a shorter check, run the following commands from the repository root with Arm GNU Toolchain on your path. These compile-check each application's main C file and print the unresolved names. Both checks currently return an error with Arm GCC 13.3.1.

```sh
sh tools/check-source.sh battery-monitor
sh tools/check-source.sh ultrasonic-ranging
```
