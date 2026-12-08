# SYS-800-Final-Report
# AuraSync — SYS 800 Capstone Repository

This repository supports the SYS 800 systems engineering capstone project on **AuraSync**, a proposed non-invasive wearable band and mobile application for overnight skin temperature (BBT) and menstrual cycle tracking[cite: 27].

## Repository Layout

* `/models`: Architecture diagrams, system block/flow models, and requirement traceability assets[cite: 36, 38, 39, 41].
* `/code`: MATLAB scripts used for architecture flow graphing and Phase IV trade-off analysis[cite: 43, 50].
* `/data`: Synthetic 28-day biphasic temperature profiles, motion/sleep signals, and ambient bedroom temperature datasets (`64.4°F`–`78.8°F`)[cite: 34, 45].
* `README.md`: Overview of the repository structure, scripts, software requirements, and data locations.

## Scripts and What They Run

* **`/code/AuraSyncElements.m`** (`AuraSyncElements.mx`): Defines the core system elements (`SensorArray`, `MicroController`, `BLEModem`, `MobileApp`, and `CloudGateway`) as nodes, maps directional signal flows (`rawTempData`, `motionData`, `filteredPayload`, `BLE Telemetry`, and `EHR Export`), builds a MATLAB `digraph`, and plots the layered **AuraSync System Flow Architecture** diagram[cite: 41, 43].
* **`/code/MATLABSweepScript.m`** (`MATLABSweepScript.mx`): Runs the Phase IV trade study sweeping overnight sensor duty cycles from `2%` to `100%` for an `80 mAh` battery (`eta = 0.85`, `8-hour` overnight / `16-hour` daytime split, and `4.50 mA` active sensing/pre-filter current) and plots estimated battery life (in days) against the `5-day` minimum target[cite: 48, 50].

## Software and Packages Needed

* **MATLAB** (with built-in graph functions such as `digraph`, `plot`, and `labeledge`) to run the scripts in `/code`[cite: 43, 50].
* **Simulink / MBSE viewing tools** (optional) if opening or inspecting model files stored in `/models`[cite: 36].

## Datasets Location

Synthetic datasets and simulated operational profiles—including the 28-day biphasic skin temperature curve (`86.0°F`–`104.0°F` sensing range, `~97.0°F` follicular baseline, `~98.0°F` luteal shift), 3-axis motion (`25 Hz`), and bedroom cooling profiles (`64.4°F`–`78.8°F`)—are located in the **`/data`** folder[cite: 33, 34, 45].
