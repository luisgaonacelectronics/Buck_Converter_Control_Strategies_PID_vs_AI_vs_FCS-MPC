# Buck_Converter_Control_Strategies_PID_vs_AI_vs_FCS-MPC

## 📌 Project Description

This project presents the modeling, simulation, and control of a **DC-DC Buck converter** using **MATLAB/Simulink**, integrating **classical control techniques** (PID), **Artificial Intelligence–based controller** and **Finite Control Set Model Predictive Control (FCS-MPC)** for voltage regulation.

The main objective is to **compare the dynamic and steady-state performance** of a conventional PID controller versus an AI-based controller and Model Predictive Control, analyzing stability, steady-state error, and transient response.

This project is intended for:
- Power electronics students
- Control and AI researchers
- Engineers working with DC-DC converters
- Applications in microgrids, automotive electronics, and embedded systems

---

## ⚙️ Key Features

- 🔋 Complete Buck converter model in Simulink  
- 🎛️ Classical PID controller as a baseline  
- 🤖 AI-based voltage controller trained in MATLAB
-     Finite Control Set Model Predictive Control (FCS-MPC)  
- 📉 Dynamic response comparison (Vout, error, control signal)  
- 📊 Data export using *To Workspace* blocks  
- 🔧 Signal normalization for AI training  
- 📄 Technical documentation included in PDF format  

---

## 🧠 Control Architecture

- **Controller input**:  
  \[
  e(t) = V_{ref} - V_{out}
  \]

- **Controller output**:  
  Normalized control signal applied to the PWM modulator

- **Typical reference values**:  
  - \( V_{ref} = 15\ \text{V} \)  
  - Output normalization gain: \( 1/15 \)

---

## 🛠️ Tools and Technologies

- MATLAB  
- Simulink  
- (Optional) Neural Network Toolbox / AI-related toolboxes  

---

## 📂 Repository Structure

```text
├── models/
│   ├── buck_ia.slx
│   ├── buck_mpc.slx
│   └── buck_pid.slx
│
├── docs/
│   ├── buck converter control.pdf
│
├── scripts/
│   └── buck_pid_vs_ia_vs_mpc.m
|   └── NN.m
│
└── README.md

