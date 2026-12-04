# 🚁 Drone Altitude Control System Using PI, PD and PID Controllers

A MATLAB and Simulink-based control systems project that models and simulates drone altitude control using Proportional-Integral (PI), Proportional-Derivative (PD), and Proportional-Integral-Derivative (PID) controllers.

The project analyses and compares the performance of three controllers to achieve stable altitude tracking with a desired reference altitude of **50 metres**.

## 📌 Project Overview

Altitude control is one of the most important functions of a drone. A drone must maintain its desired altitude while responding to changes in its vertical motion.

This project uses a mathematical model of drone vertical dynamics and implements three different feedback controllers. Their performance is evaluated using MATLAB simulations and Simulink.

## 🎯 Objectives

- Develop a mathematical model of drone altitude dynamics.
- Derive the drone transfer function.
- Analyse open-loop system behaviour and poles.
- Design and implement PI, PD and PID controllers.
- Simulate the controllers using MATLAB.
- Implement the control system using Simulink.
- Compare controller performance based on rise time, settling time, overshoot and steady-state error.

## ⚙️ Mathematical Model

The vertical motion of the drone is represented by:

\[
m\ddot{h}(t)+b\dot{h}(t)=u(t)
\]

| Parameter | Value |
|---|---|
| Drone Mass (m) | 1.2 kg |
| Damping Coefficient (b) | 0.8 Ns/m |
| Gravitational Acceleration (g) | 9.81 m/s² |
| Target Altitude | 50 m |

The resulting transfer function is:

\[
G(s)=\frac{1}{1.2s^2+0.8s}
\]

**System poles:**
- s = 0
- s = -0.6667

## 🎮 Controller Design

Three controllers are implemented and analysed.

| Controller | Kp | Ki | Kd |
|---|---:|---:|---:|
| PI | 4 | 2 | - |
| PD | 20 | - | 5 |
| PID | 20 | 10 | 5 |

### 1. PI Controller
Combines proportional and integral actions to correct altitude error.

### 2. PD Controller
Combines proportional and derivative actions to improve damping and transient response.

### 3. PID Controller
Combines proportional, integral and derivative actions to achieve a balanced control response.

## 💻 Technologies Used

- MATLAB
- Simulink
- MATLAB Control System Toolbox
- PID Controller
- Transfer Function Modelling
- Feedback Control Systems

## 📂 Project Structure

```text
Drone_Altitude_Control/
│
├── MATLAB/
│   ├── Drone_Model.m
│   ├── PI_Controller.m
│   ├── PD_Controller.m
│   ├── PID_Controller.m
│   └── Controller_Comparison.m
│
├── Simulink/
│   └── Drone_Altitude_Control.slx
│
├── README.md
└── .gitignore
```

## 📊 Simulation Results

The following table presents the performance obtained from MATLAB simulations.

| Performance Parameter | PI | PD | PID |
|---|---:|---:|---:|
| Rise Time (s) | 0.5889 | 0.2521 | 0.2458 |
| Settling Time (s) | 50.6802 | 1.6310 | 1.8921 |
| Overshoot (%) | 90.3580 | 20.7131 | 26.1668 |
| Steady-State Error | 0 | 0 | 0 |
| Peak Time (s) | 1.7415 | 0.6098 | 0.6292 |

### Key Observations

- **PI Controller:** Shows higher overshoot and slower settling.
- **PD Controller:** Achieves the lowest overshoot and shortest settling time.
- **PID Controller:** Achieves the fastest rise time.

For the selected controller gains, the PD controller provides the best settling-time and overshoot performance.

## 🖥️ Simulink Implementation

The project includes a Simulink model containing three parallel feedback control loops.

The model uses:

- Step Input
- Sum Blocks
- PI Controller
- PD Controller
- PID Controller
- Transfer Function Blocks
- Mux
- Scope

The Scope displays the altitude responses of all three controllers for comparison.

## ▶️ How to Run the Project

1. Install MATLAB with Control System Toolbox and Simulink.
2. Clone or download this repository.
3. Open MATLAB.
4. Navigate to the downloaded project directory.
5. Open the `MATLAB` folder.
6. Run `Drone_Model.m`.
7. Run the individual PI, PD and PID controller scripts.
8. Run `Controller_Comparison.m`.
9. Open the `Simulink` folder.
10. Open `Drone_Altitude_Control.slx` and click Run.

## ⚠️ Project Limitations

- Uses a simplified linearized vertical-motion model.
- Aerodynamic effects and sensor noise are not fully modelled.
- Hardware implementation was not performed.
- All results are based on software simulations.
- Controller performance depends on the selected gains.

## 🚀 Future Scope

- Implement the control system on a physical drone.
- Introduce real-time altitude sensors.
- Study disturbance rejection.
- Implement automatic PID gain tuning.
- Include actuator saturation and sensor noise models.

## 👨‍💻 Author

**Faizan Ali Sayyed**

Bachelor of Technology  
Electronics and Communication Engineering  
REVA University, Bengaluru

---

⭐ If you find this project useful, consider giving this repository a star!