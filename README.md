# Advanced Control Methods (ACMI) & Hardware Control Labs

![MATLAB](https://img.shields.io/badge/MATLAB-R2024a%2B-orange) ![Simulink](https://img.shields.io/badge/Simulink-Control%20%26%20HIL-blue) ![Hardware](https://img.shields.io/badge/Hardware-Quanser%20Qube%20%7C%20BRS%20Pendulum-green) ![Digital Twin](https://img.shields.io/badge/HIL-Unity%204ms%20Digital%20Twin-red)

> Three hands-on control engineering labs completed at **Hochschule Darmstadt** covering **PT1 & Recursive Least Squares (RLS) system identification** on a Quanser Qube-Servo 2, **smartphone IMU sensing & nonlinear linearization** of a Beam-Rotor-Slide (BRS) propeller pendulum, and **continuous PIDF vs. digital 2-DOF PI-P cascade control** benchmarked across Simulink, a **Unity digital twin (4 ms)**, and real BRS hardware.

![Lab 3 Controller Comparison](media/lab3_combined_comparison.png)

## Lab Overview

| Lab | System / Hardware | Core Methods & Deliverables |
| :--- | :--- | :--- |
| **Lab 1** (`lab01_system_id_qube/`) | Quanser Qube-Servo 2 | Static characterization, PT1/ARX/RLS identification ($T_0 = 2\text{ ms}$), Bode frequency validation, cascade position control, and LTV adaptive control |
| **Lab 2** (`lab02_imu_linearization/`) | Smartphone IMU (`phyphox`) & BRS Pendulum | Real-time IMU streaming (~396 Hz), Taylor-series linearization across operating points, free-fall inertia/damping estimation, static equilibrium thrust fit, and 2nd-order discrete RLS |
| **Lab 3** (`lab03_digital_control_hil/`) | BRS Pendulum + Unity Digital Twin | Continuous 1-DOF PIDF with anti-windup, discrete 2-DOF PI-P cascade control ($T_s = 2\text{ ms}$), real-time Unity HIL (~4 ms avg), and 3-platform benchmarking |

---

## Experimental Results

### Lab 1: Quanser Qube-Servo 2 Identification & Cascade Control
* **Static Characterization:** Confirmed linear voltage-to-velocity behavior with least-squares gain $K = 24.63\text{ rad/(s}\cdot\text{V)}$.
* **System Identification ($T_0 = 0.002\text{ s}$):** Fitted a continuous PT1 model ($K_p = 25.15$, $T_p = 0.3181\text{ s}$) achieving **94.09% NRMSE** fit, closely matched by offline ARX and online RLS estimation:

| Identification Method | Denominator ($a_1$) | Numerator ($b_1$) | NRMSE Fit |
| :--- | :---: | :---: | :---: |
| **PT1 Discretized (`c2d`, ZOH)** | 0.9937 | 0.1576 | 94.09% |
| **ARX Polynomial `[1 1 1]`** | 0.9930 | 0.1368 | — |
| **Online RLS (Simulink)** | 0.9931 | 0.1555 | — |

* **Frequency-Domain Validation (Bode Plot, $\omega_c = 3.14\text{ rad/s}$):** Verified model accuracy at $0.33\omega_c$, $\omega_c$, and $3\omega_c$:
  * At $3.14\text{ rad/s}$: Model **$25.0\text{ dB} / -45.0^\circ$** vs. Hardware **$26.59\text{ dB} / -45.77^\circ$**.
  * At $9.43\text{ rad/s}$: Model **$18.0\text{ dB} / -71.5^\circ$** vs. Hardware **$20.16\text{ dB} / -73.56^\circ$**.
* **Cascade & LTV Control:** Placed inner velocity pole at $s_{\text{CL,vel}} = -30$ ($K_d \approx 0.34$) and tuned outer position gain $K_p = 17.673$ ($D = 0.707$, **5.06% overshoot** at $0.199\text{ s}$, **$64.6^\circ$ phase margin**). On the LTV plant, fixed gains drifted from **~8% to ~14% overshoot**, demonstrating the need for online adaptation.

![Lab 1 System Identification & Validation](media/lab1_rls_validation.png)

---

### Lab 2: IMU Sensing & Nonlinear BRS Pendulum Modeling
* **Real-Time IMU Acquisition (`phyphox` → MATLAB):** Streamed 3-axis accelerometer data at **395.7 Hz average sample rate** and integrated real-time gyroscope angular velocity to count chair rotations.
* **Operating-Point Linearization:** Taylor-series linearization of $a_2\ddot{y} + a_1\dot{y} + a_0\sin(y) = b_0 u$ around $y_{\text{OP}} = 70^\circ$ matched the nonlinear plant tightly for small excursions ($68^\circ \to 72^\circ$), with growing deviation for wider steps ($60^\circ \to 80^\circ$) or mismatched operating points ($y_{\text{OP}} = 30^\circ$).
* **Physical Parameter Identification (Free Fall & Static Equilibrium):**
  * **Moment of Inertia ($x = 0.09\text{ m}$):** Geometric $J = 0.0476\text{ kg}\cdot\text{m}^2$ vs. experimental energy upper bound $J = 0.0548\text{ kg}\cdot\text{m}^2$ (slider up) and $0.0598\text{ kg}\cdot\text{m}^2$ (slider down).
  * **Viscous Damping & Thrust Gain:** Envelope-fitted damping $d = 0.0040$; rotor thrust gain $b_0 = 0.0306$.
  * **Center of Gravity $l(x)$:** Geometric $0.1875\text{ m}$ / $0.3190\text{ m}$ vs. experimental $0.1725\text{ m}$ / $0.3041\text{ m}$.
* **Discrete 2nd-Order LTI Identification (Step $20^\circ \to 40^\circ$):** Achieved **82.59% fit** for slider UP ($a_1 = -1.999, a_2 = 0.999, b_1 = 0.000677, b_2 = -0.000620$) and **42.68% fit** for slider DOWN due to stronger oscillation/nonlinearity.

![Lab 2 Real-Time Gyroscope Acquisition](media/lab2_imu_gyro.png)
![Lab 2 Step Response Validation](media/lab2_step_response.png)

---

### Lab 3: Continuous PIDF vs. Digital 2-DOF PI-P & Unity HIL
* **Continuous 1-DOF PIDF (Simulink, $\phi_{\text{OP}} = 25^\circ$, saturation $0 < u < 60$ with anti-windup):** Tuned $K_p = 1061.6$, $K_i = 2120.0$, $K_d = 130.56$. Tracked well in the DOWN configuration but degraded in the UP configuration due to operating-point sensitivity.
* **Unity Digital Twin Real-Time Verification:** 120 s simulation matched 120 s wall-clock time with an average sampling time of **$T_{s,\text{avg}} = 4.00\text{ ms}$** ($T_{s,\text{max}} = 20\text{ ms}$).
* **Digital 2-DOF PI-P Cascade Controller ($T_s = 2\text{ ms}$, $\omega_c = 15\text{ rad/s}$):** Derived discrete gains $q_{0,\text{PI}} = 8.1738$, $q_{1,\text{PI}} = -8.1441$, $q_{0,\text{P}} = 0.7021$ and benchmarked tracking across $25^\circ \to 35^\circ \to 25^\circ \to 35^\circ \to 0^\circ$:

| Platform | Tracking Behavior | Control Effort & Disturbance Recovery |
| :--- | :--- | :--- |
| **Nonlinear Simulink Model (Task 4)** | Smooth steps, minimal overshoot | Clean step commands; underestimates real actuator effort |
| **Unity Virtual Twin (Task 6, 4 ms)** | Closely matches nonlinear model | Moderate control effort; fast recovery after slider disturbance |
| **Real BRS Hardware (Task 5)** | Tracks full reference profile reliably | Aggressive high-frequency control activity due to sensor noise, friction & unmodeled dynamics |

![Lab 3 Angle Tracking Comparison](media/lab3_angle_comparison.png)

---

## Key Learnings

* **Online vs. Offline Identification:** Online RLS converged closely to offline MATLAB System Identification Toolbox estimates ($a_1 = 0.9931$ vs. $0.9937$), while Bode frequency-domain tests revealed minor high-frequency magnitude/phase discrepancies invisible in simple step responses.
* **Limits of Linearization & Real Sensor Effects:** Linear models are only accurate near their operating point—moving the BRS slider shifts inertia and center of gravity enough to degrade fixed-gain controllers. Comparing `phyphox` against the BRS encoder also highlighted real-world smartphone drift and mounting-offset errors.
* **1-DOF PIDF vs. 2-DOF PI-P & Anti-Windup:** A 2-DOF digital PI-P cascade controller decouples reference tracking from disturbance rejection, reducing noise amplification and overshoot compared to a 1-DOF PIDF controller. Adding anti-windup under actuator saturation ($0 < u < 60$) is essential to prevent integrator buildup and slow recovery.
* **Simulation vs. Digital Twin vs. Hardware Gap:** Ideal Simulink models consistently underestimate actuator bandwidth requirements; co-simulating with a real-time Unity digital twin (~4 ms) bridges much of this gap before hardware deployment.

---

## Repository Structure

```text
├── lab01_system_id_qube/        # Quanser Qube Simulink models (T1–T7) & .mat datasets
├── lab02_imu_linearization/     # phyphox MATLAB scripts, linearization .slx & experiment scripts
├── lab03_digital_control_hil/   # PIDF/PI-P Simulink models, Unity HIL scripts & Task 7 comparisons
├── media/                       # Key plots & benchmark figures
├── .gitignore
├── LICENSE
└── README.md
```

---

## Prerequisites & How to Run
* **Software:** MATLAB & Simulink **R2024a** or newer (Control System Toolbox, System Identification Toolbox).
* **Hardware / External Apps (for live acquisition & HIL only):** Quanser Qube-Servo 2 (QUARC), `phyphox` mobile app, and the BRS Unity Digital Twin.
* **Offline Replay:** Analysis scripts (`Task4inspect.m`, `Task5inspect.m`, `Task6inspect.m`, `L3T2_run.m`, `L3T4_PIxP_run.m`, `Task7.m`) run directly in MATLAB with the included `.mat` files and `.slx` models.

```bash
git clone [https://github.com/](https://github.com/)AniketSherigar/acmi-system-id-digital-control.git
```
