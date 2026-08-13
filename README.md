# PWM Boost Converter — MATLAB + LTspice Analysis

A complete simulation and analysis project for a **12 V PWM boost converter**, combining MATLAB calculations with LTspice transient simulations.

## Converter Parameters

| Parameter | Value |
|---|---:|
| Input voltage | 12 V |
| Inductor | 220 µH |
| Capacitor | 100 µF |
| Load resistance | 10 Ω |
| Switching frequency | 50 kHz |
| PWM period | 20 µs |

## Project Structure

```text
PWM-Boost-Converter-GitHub/
│
├── boost_converter_analysis.m
├── README.md
│
├── 01_MATLAB/
│   └── MATLAB_Duty_Cycle_vs_Output_Voltage.png
│
├── 02_LTspice_Results/
│   ├── LTspice_25pct_Duty_Cycle.png
│   ├── LTspice_50pct_Duty_Cycle.png
│   └── LTspice_75pct_Duty_Cycle.png
│
└── 03_LTspice_Circuit/
    └── LTspice_Boost_Converter_Circuit.png
```

## 1. MATLAB Analysis

For an ideal boost converter:

**Vout = Vin / (1 − D)**

For a 12 V input, the theoretical values are:

- 25% duty cycle → 16 V
- 50% duty cycle → 24 V
- 75% duty cycle → 48 V

### MATLAB Result

![MATLAB Duty Cycle vs Output Voltage](01_MATLAB/MATLAB_Duty_Cycle_vs_Output_Voltage.png)

The MATLAB graph shows the theoretical relationship between PWM duty cycle and ideal output voltage.

## 2. LTspice Transient Results

The LTspice model was tested at three PWM duty cycles. The screenshots below show the simulated output-voltage response.

### 25% Duty Cycle

![LTspice 25% Duty Cycle](02_LTspice_Results/LTspice_25pct_Duty_Cycle.png)

### 50% Duty Cycle

![LTspice 50% Duty Cycle](02_LTspice_Results/LTspice_50pct_Duty_Cycle.png)

### 75% Duty Cycle

![LTspice 75% Duty Cycle](02_LTspice_Results/LTspice_75pct_Duty_Cycle.png)

## 3. LTspice Circuit

![LTspice Boost Converter Circuit](03_LTspice_Circuit/LTspice_Boost_Converter_Circuit.png)

## MATLAB vs LTspice

The MATLAB calculation represents the **ideal boost-converter relationship**, while LTspice includes switching/transient behavior and the component models used in the simulated circuit.

Therefore, the LTspice output does not have to exactly equal the ideal MATLAB values.

## Key Engineering Observation

Increasing the PWM duty cycle increases the boost converter's output voltage. In the ideal model, the output rises according to:

**Vout = Vin / (1 − D)**

In a practical converter, losses, component parasitics, switch/diode characteristics, transient response, and control limitations cause deviations from the ideal equation.

## Tools Used

- MATLAB
- LTspice
- PWM switching
- DC-DC boost converter analysis
- Numerical transient simulation

## Author

**Utkarsh Atroulia**
