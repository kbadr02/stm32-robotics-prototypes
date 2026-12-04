# STM32 robotics prototypes

Two STM32F407VG firmware prototypes explore how a robot can respond to battery voltage and estimate distance from an ultrasonic echo. A separate STM32F103 controller board brings motor and sensor interfaces into a KiCad design.

| Project | Design | Inspect |
| --- | --- | --- |
| Battery monitor | ADC1 samples battery voltage. The control logic compares raw ADC counts against two thresholds, 2172 and 2016, and uses TIM1 PWM outputs for motor control. | [Application code](firmware/battery-monitor/Core/Src/main.c) · [Block diagram](docs/battery-monitor.png) |
| Ultrasonic ranging | A GPIO triggers a measurement every 500 ms. The timer callback uses two capture values to estimate echo duration and distance. | [Application code](firmware/ultrasonic-ranging/Core/Src/main.c) · [Block diagram](docs/ultrasonic-ranging.png) |
| Robot controller PCB | The STM32F103RCT6 connects to a motor-control circuit, sensor headers, SWD, UART, and a wireless module. The layout includes 47 footprints and 16 vias. | [Schematic](hardware/robot-controller/2025_04_STM32F103_RobotBrain.kicad_sch) · [Layout](hardware/robot-controller/2025_04_STM32F103_RobotBrain.kicad_pcb) · [BOM](hardware/robot-controller/BOM) |

## Opening the projects

In STM32CubeIDE, import either directory under [firmware](firmware) as an existing project. Each includes its CubeMX configuration, startup code, STM32 HAL, and CMSIS sources. Open the [board project](hardware/robot-controller/2025_04_STM32F103_RobotBrain.kicad_pro) in KiCad 9 to inspect the controller and its motor-control sheet. The schematic title block credits Goncalo Martins. Component and firmware library credits are retained with the source.

## Verification status

An Arm GCC 13.3.1 syntax check identified unresolved PWM and GPIO names in the battery monitor and missing trigger-pin definitions in the ranging application. The ranging timer configuration also needs calibration before its distance estimates can be used. Both firmware projects require further work before a hardware demonstration.

KiCad 9.0.1 reported 17 design-rule violations and 52 unconnected items on the controller board. Fabrication and bench measurements are unverified.
