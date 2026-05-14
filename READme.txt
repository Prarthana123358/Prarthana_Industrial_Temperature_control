# Industrial Temperature Control using PI Controller

## Project Overview
This project demonstrates the design and simulation of an Industrial Temperature Control System using a PI Controller in MATLAB Simulink.

The thermal system is modeled using a first-order transfer function, and a PI controller is implemented to achieve:
- Stable response
- Near zero steady-state error
- Low overshoot
- Disturbance rejection

---

# Problem Statement

Design a controller for regulating the temperature of a furnace system.

The thermal system is approximated as:

\[
G(s)=\frac{2}{10s+1}
\]

Where:
- Input = Heater Power
- Output = Temperature
- Disturbance = Heat loss at \(t = 15s\)

---

# Objectives

- Design PI/PID controller
- Simulate system response
- Achieve steady-state error ≈ 0
- Maintain overshoot < 5%
- Evaluate disturbance rejection

---

# Software Used

- MATLAB
- Simulink

---

# Transfer Function

Plant model:

\[
G(s)=\frac{2}{10s+1}
\]

PI controller:

\[
C(s)=K_p+\frac{K_i}{s}
\]

Controller parameters used:

| Parameter | Value |
|---|---|
| \(K_p\) | 1 |
| \(K_i\) | 0.3 |

---

# Simulink Model

The Simulink model contains:
- Step Input
- Sum Blocks
- PI Controller
- Transfer Function Block
- Disturbance Input
- Scope

---

# Simulation Procedure

1. Open MATLAB
2. Launch Simulink
3. Create a blank model
4. Add required blocks
5. Configure transfer function:
   - Numerator = [2]
   - Denominator = [10 1]
6. Configure PI Controller:
   - P = 1
   - I = 0.3
7. Add disturbance at 15 sec
8. Run simulation
9. Observe output response in Scope

---

# Results

The system successfully achieved:
- Stable response
- Near zero steady-state error
- Reduced overshoot
- Disturbance rejection

---

# Output Response

The output graph shows:
- Smooth rise in temperature
- Small overshoot
- Recovery after disturbance
- Stable settling

---

# Applications

- Industrial furnace temperature control
- Process industries
- Thermal automation systems
- HVAC systems

---

# Future Improvements

- Implement PID controller
- Apply adaptive control
- Use fuzzy logic control
- Implement real-time hardware control

---

# Author

Prarthana 
Raghu 