# Design of an Intelligent EMS for Multi-Port EV Charging

<p align="center">
  <img src="https://github.com/user-attachments/assets/42339dbd-c569-421b-836d-e9dc7081541b" width="800"/>
</p>

# System Overview

The proposed system architecture integrates a photovoltaic (PV) generation unit, MPPT-controlled DC–DC conversion stage, grid-synchronized bidirectional converter, and a multi-port EV charging infrastructure through a common DC bus. The Energy Management System (EMS) dynamically coordinates power flow between the solar array, utility grid, and EV charging ports to ensure stable operation, adaptive power sharing, and efficient utilization of available renewable energy.

The solar PV array acts as the primary energy source and is interfaced through an MPPT-controlled boost converter to maintain maximum power extraction under varying environmental conditions. A grid-connected bidirectional converter synchronized using a PLL enables controlled power exchange with the utility grid while maintaining DC bus stability. Multiple EV charging ports are connected through bidirectional DC–DC converters, allowing intelligent charging and discharging control based on real-time operating conditions.

The architecture supports both grid-connected and islanded operating modes while implementing dynamic current scaling and coordinated energy management for multi-port EV charging applications.


# Key Features

- 48 kW PV array with P&O MPPT control
- Intelligent Energy Management System (EMS)
- Grid-connected three-phase VSI
- PLL-based grid synchronization
- Multi-port EV charging infrastructure
- Bidirectional DC–DC converter control
- Dynamic charging/discharging current scaling
- Grid-connected and islanded mode operation
- MATLAB/Simulink-based implementation

---

# Simulation Models

## MPPT and Boost Converter

<table>
<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/b9b22140-94a2-4499-a61b-9a7151548a37" width="400"/><br>
<b>MPPT Controller Model</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/34dbb985-d812-417d-a3b2-a4f1d1494ed8" width="400"/><br>
<b>MPPT Subsystem</b>
</td>
</tr>

<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/0b567722-b893-45f1-9d50-fada9420a2bc" width="400"/><br>
<b>Duty Cycle Response</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/a6757b80-693f-443b-bf22-0fb603a2fce1" width="400"/><br>
<b>Boost Converter Output</b>
</td>
</tr>
</table>

The PV array is interfaced through a boost converter controlled using a Perturb and Observe (P&O) MPPT algorithm. The controller dynamically adjusts converter duty cycle to maintain operation at the maximum power point under varying environmental conditions.

---

## Grid-Tied VSI and PLL

<table>
<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/c7e4984c-1bce-4bd2-b3a9-602a9b4b8b40" width="400"/><br>
<b>Grid-Tied VSI Model</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/33975dc8-335e-47d2-91a5-dcf0e774a3c5" width="400"/><br>
<b>PLL Subsystem</b>
</td>
</tr>

<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/4cdbe0ec-8a62-44ab-8ab7-4bada86abeb1" width="400"/><br>
<b>Current Control Loop</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/8f27e018-558a-442d-9ec8-2ac78344606f" width="400"/><br>
<b>VSI Output Voltage</b>
</td>
</tr>
</table>

The inverter subsystem synchronizes the DC bus with the utility grid using PLL-based phase tracking and dq-frame current control techniques.

---

## Bidirectional DC–DC Converter

<table>
<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/dd38217b-4063-4cc4-9bc8-2f3c7436fa97" width="400"/><br>
<b>Bidirectional Converter Model</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/3c212d59-082e-44f5-ad63-2f3a3ace5f69" width="400"/><br>
<b>Charging Current Loop</b>
</td>
</tr>

<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/b16b54c7-30ff-4d33-81fc-0dd7033907d9" width="400"/><br>
<b>Discharging Current Loop</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/ca2415ae-2671-4dc7-84c0-4f45bf5ffdf9" width="400"/><br>
<b>PWM Selector Logic</b>
</td>
</tr>
</table>

The bidirectional converter subsystem enables controlled charging and discharging operation between EV batteries and the common DC bus.

---

## Energy Management System (EMS)

<table>
<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/76b308e8-42a8-4fe0-ace6-cbe52df50e48" width="400"/><br>
<b>EMS MATLAB Logic</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/018ad704-8611-473f-af91-4196d2e12a11" width="400"/><br>
<b>Case 1: Grid OFF</b>
</td>
</tr>

<tr>
<td align="center">
<img src="https://github.com/user-attachments/assets/e789684f-c83d-4c7f-8a77-8b5e7d20bda7" width="400"/><br>
<b>Case 2: Grid ON</b>
</td>

<td align="center">
<img src="https://github.com/user-attachments/assets/e615bef0-4c1a-4e42-b022-165464b6c8ec" width="400"/><br>
<b>Battery Parameters</b>
</td>
</tr>
</table>

The EMS dynamically allocates charging and discharging current references based on:
- Grid status
- Number of active EV ports
- Charging/discharging mode
- Available PV power

This ensures stable operation while maintaining the total system power within the 48 kW capacity limit.

---

# Technologies Used

- MATLAB/Simulink
- Power Electronics
- MPPT Algorithms
- Grid Synchronization
- dq Reference Frame Control
- Bidirectional DC–DC Converters
- Energy Management Systems
- EV Charging Infrastructure

---

# Detailed Project Report

For complete system modeling, converter design, EMS logic, control implementation, and simulation analysis, please refer to the full project report included in this repository.

---

# Current Limitations

- The grid synchronization subsystem requires further tuning for robust operation under abrupt transient conditions.
- Auxiliary conditioning and switching logic were incorporated to stabilize integrated simulation behavior during grid-connected and islanded mode transitions.
- The project primarily focuses on EMS coordination, converter interaction, and system-level simulation validation in MATLAB/Simulink.

---

# Future Scope

- FPGA-based real-time implementation
- SoC-aware intelligent EMS
- Integrated multi-port converter architecture
- Hardware deployment and validation
- Advanced predictive control strategies

---

# License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

# Author

**Ketan Singh**  
B.Tech Electrical Engineering (Major: E-Vehicles) 

---
