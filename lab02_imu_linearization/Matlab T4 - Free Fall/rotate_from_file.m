close all; clear; clc;

% Load your saved MAT file
load('Exp4_9Dec_0919.mat');   % <-- your file name

% Your MAT file contains:
% PA  = X acceleration
% PAD = Y acceleration
% t   = time

X = PA(:);
Y = PAD(:);
T = t(:);

% --- Compute rotation angle ---
theta = atan2(Y, X);     % radians
theta = unwrap(theta);   % smooth
theta = rad2deg(theta);  % degrees

% --- Plot rotation angle ---
figure;
plot(T, theta, 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Rotation Angle (°)');
title('Rotation Angle from Acceleration (PA & PAD)');
grid on;

% --- Calculate positive / negative / total rotation ---
dtheta = diff(theta);

pos_rot = sum(dtheta(dtheta > 0));
neg_rot = sum(dtheta(dtheta < 0));
total_rot = pos_rot + abs(neg_rot);
net_rot = pos_rot + neg_rot;

fprintf("Positive rotation: %.2f°\n", pos_rot);
fprintf("Negative rotation: %.2f°\n", neg_rot);
fprintf("Total rotation: %.2f°\n", total_rot);
fprintf("Net rotation: %.2f°\n", net_rot);
