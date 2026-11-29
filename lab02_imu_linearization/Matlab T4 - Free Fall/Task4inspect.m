clc; clear all; close all;

%% Parameters 

% Current Experiment
x = 0.09; % [m]  slider up=0.09 down=0.34

% BRS Design
mb = 0.3; mr = 0.087; ms = 0.430; % [kg]
mbrs = mb+mr+ms;
lb = 0.473; lr = 0.5; % [m]

g = 9.81;

%% Equations (1) and (2) from Geometry

% Center of Mass l(x)
lofXgeom = (x*ms+lb/2*mb+lr*mr)/mbrs;
% Inertia J(x)
JofXgeom = 1/3*mb*lb^2+mr*lr^2+ms*x^2;

fprintf('Slider Position: x = %.2f \n', x)
fprintf('l (Geometry): l = %.4f \n', lofXgeom)
fprintf('J (Geometry): J = %.4f \n', JofXgeom)

%% 4.2  ---  J(x) by Experiment

% Import your measurement (raw data)
load Exp4_9Dec_0950.mat

% Preprocessing data if necessary: 
% shorten vectors; remove offsets
% ... 2DO ...
t=t-t(1);

% Save in phi_rad and phid_rad
phid_rad = PAD / 180 * pi;
phi_rad = PA / 180 * pi;
clear PA PAD

% Determine maximum of angular velocity
phid_radMax = min(phid_rad);

% Calculate J(x) from eqn. (4)
JupperBound = 2*mbrs*g*lofXgeom/phid_radMax^2;

fprintf('J (upper bound): J = %.4f \n', JupperBound)

%% 4.3  --- d from comparison with Enveloping Curve

% Define envelope eqn. (5)
d = 0.004; % "play with d"
tEnv = 0:0.1:max(t);
env = pi/2*exp(-d/2/JofXgeom*tEnv);

% Plot phi_rad together with env
delayFreeFall = 0.3; % shift envelope to start of free fall

figure
plot(t,phi_rad,'blue',tEnv+delayFreeFall,env,'--red');
legend("Pos Measurement", "Envelope")
grid on

fprintf('d (envelope): d = %.4f \n', d)

%% 4.4  ---  Measurement vs NL Model

a0 = g*mbrs*lofXgeom; a1 = d; a2 = JofXgeom;
tSpan = [0, max(t)];
y0 = [pi/2, 0];
fdglNL = @(t,y) [y(2); -a1/a2*y(2)-a0/a2*sin(y(1))];
[tSim, phiSim] = ode45(fdglNL,tSpan,y0);
figure
plot(t,phi_rad,'blue',tSim+delayFreeFall,phiSim(:,1),'red')
legend("Pos Measurement", "Pos NL Model")
grid on






