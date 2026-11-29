clc; clear all; close all;

L3T2_myBRSparams

%% create transfer function for linearized BRS system
s = tf('s');
G_brs_lin = b0L / (a2L*s^2 + a1L*s + a0L)  % 2DO: define correct transfer function !!!!!!!!!!!!!!!!!!!!

%% design controller in PID tuner app

% ...
% export the controller to workspace
% ...

%% check the controller "by hand"

% now assuming the controller is available 
% in the workspace as variable "C" ...

% Gc = tf(C);
% Gref = feedback(Gc*Gp,1);
% [y,t] = step(Gref);
% u = lsim(Gc,1-y,t);
% figure
% plot(t,y,'red')
% grid on
% figure
% plot(t,u,'black')
% grid on

%% isolate controller parameters

% still assuming the controller is available 
% in the workspace as variable "C" ...

% Kp = C.Kp 
% Ki = C.Ki 
% Kd = C.Kd
% Tf = C.Tf