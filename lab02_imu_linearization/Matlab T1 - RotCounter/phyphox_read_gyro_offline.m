%% Offline Phyphox Chair Experiment in MATLAB
clear all; close all; clc;

%% --- OFFLINE MODE: Load exported Phyphox CSV ---
data = readtable( ...
    'C:/Users/KIIT/OneDrive/Desktop/ACIMS/Labs/Lab-2/Lab2 Prep and Main Tasks-20251117/T1 - RotCounter/Prep_Gyroscope_Realtime/Gyroscope rotation rate 2025-12-08 20-27-42/Raw Data.csv', ...
    "VariableNamingRule", "preserve");

%% Extract data using exact Phyphox column names
T = data.("Time (s)");
X = data.("Gyroscope x (rad/s)");
Y = data.("Gyroscope y (rad/s)");
Z = data.("Gyroscope z (rad/s)");
% AbsVal = data.("Absolute (rad/s)");   % Optional

%% ---- Plot angular velocity signals ----
figure('Name','Gyroscope');

subplot(3,1,1);
plot(T, X); grid on;
xlabel('t (s)');
ylabel('\omega_X (rad/s)');
title('Gyro X');

subplot(3,1,2);
plot(T, Y); grid on;
xlabel('t (s)');
ylabel('\omega_Y (rad/s)');
title('Gyro Y');

subplot(3,1,3);
plot(T, Z); grid on;
xlabel('t (s)');
ylabel('\omega_Z (rad/s)');
title('Gyro Z');

%% ---- Duration of measurement ----
duration = T(end) - T(1);
fprintf('Actual duration of measurement: %.3f seconds\n', duration);

%% ---- Sampling rate ----
avgSampleRate = 1 / mean(diff(T));
fprintf('Sampling rate (avg.): %.2f Hz\n', avgSampleRate);

%% ---- Compute angular displacement by integrating Z ----
phid_rad = cumtrapz(T, Z);       % integrate angular velocity
num_turns = phid_rad(end) / (2*pi);

fprintf('The chair completed approximately %.2f turns.\n', num_turns);

%% ---- Save results ----
t = T;
save myMeasurements2.mat phid_rad t

%% ---- Plot angular displacement ----
figure('Name','Angular displacement');
plot(t, phid_rad); grid on;
xlabel('t (s)');
ylabel('\phi (rad)');
title('Angular displacement over time');
