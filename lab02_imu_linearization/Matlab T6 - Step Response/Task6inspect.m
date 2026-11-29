clc; clear all; close all;

%% Params 
g = 9.81;
mb = 0.3; mr = 0.087; ms = 0.430; mbrs = mb+mr+ms;
lb = 0.473; lr = 0.5;
x = 0.09; % or slider down: x = 0.34;

% Calculate l(x) via eqn. (1) and J(x) via eqn. (2)
lofXgeom = (x*ms+lb/2*mb+lr*mr)/mbrs;
JofXgeom = 1/3*mb*lb^2+mr*lr^2+ms*x^2;

% Import your measurement (raw data)
load('Exp6_9Dec_1102.mat')  % Added quotes for correct MATLAB load syntax

%% 6.2 Nonlinear model vs experiment

% Parameters (as used in report)
a0 = g * mbrs * lofXgeom;      % gravity term
a1 = 0.0039;                   % damping (from Task 4)
a2 = JofXgeom;                 % inertia
b0 = 0.0306;                   % from Task 5

% Use constant input corresponding to 40°
u = 1;   % input already scaled in experiment (report assumption)

tSpan = [0 max(t)];
y0 = [deg2rad(20); 0];         % initial condition

fdglNL = @(t,y) [ ...
    y(2);
    -a1/a2*y(2) - a0/a2*sin(y(1)) + b0/a2*u
];

[tSim, ySim] = ode45(fdglNL, tSpan, y0);

figure
delayStep = 20;   % as used in report
plot(t, deg2rad(PA), 'b', tSim + delayStep, ySim(:,1), 'r')
grid on
xlabel('Time [s]')
ylabel('\phi [rad]')
legend('Experiment','NL model')
title('Task 6.2 – Nonlinear model vs experiment')


%% 6.3 Linearized model vs experiment

phi_OP = deg2rad(30);

% Linearized coefficients
A = [ 0                    1 ;
     -a0*cos(phi_OP)/a2  -a1/a2 ];

B = [0;
     b0/a2];

C = [1 0];
D = 0;

sysLin = ss(A,B,C,D);

% Input: step from 20° to 40° (subtract OP)
u_lin = deg2rad(40 - 30) * ones(size(t));

% Initial condition (20° - OP)
x0 = [deg2rad(20 - 30); 0];

% --- Make time vector evenly spaced for lsim ---
t_even = linspace(t(1), t(end), length(t));
u_lin_even = interp1(t, u_lin, t_even, 'linear');

[yLin, ~] = lsim(sysLin, u_lin_even, t_even, x0);

figure
plot(t, deg2rad(PA), 'b', t_even, yLin + phi_OP, 'r')
grid on
xlabel('Time [s]')
ylabel('\phi [rad]')
legend('Experiment','Linearized model')
title('Task 6.3 – Linearized model vs experiment')


%% 6.4 Discrete LTI model (identified via RLS)

% Sampling time
Ts = mean(diff(t));

% Identified parameters (from report)
a1_id = -1.999;
a2_id = 0.999;
b1_id = 0.0006766;
b2_id = -0.0006202;

% Discrete transfer function
Hz = tf([0 b1_id b2_id],[1 a1_id a2_id],Ts);

% Remove operating point
phi_op = deg2rad(30);
phi_id = deg2rad(PA) - phi_op;

% Input signal (step 20° -> 40°)
u_id = deg2rad(40 - 20) * ones(size(t));

% --- Create evenly spaced time vector for discrete simulation ---
t_even = 0:Ts:(length(u_id)-1)*Ts;

% Simulate
phi_sim_id = lsim(Hz, u_id, t_even);

figure
plot(t, phi_id, 'b', t_even, phi_sim_id, 'r')
grid on
xlabel('Time [s]')
ylabel('\Delta\phi [rad]')
legend('Experiment','Identified LTI model')
title('Task 6.4 – Discrete LTI model vs experiment')
