%% Task 7 - Comparison using .fig files
% Extract data from .fig files and create comparison plots

clear; clc; close all;

%% Load .fig files and extract data
% Task 4 - Simulation
fig4_1 = openfig('Task4fig1.fig', 'invisible');
fig4_2 = openfig('Task4fig2.fig', 'invisible');

% Task 5 - Real Hardware
fig5_1 = openfig('Fig1_Task5.fig', 'invisible');
fig5_2 = openfig('Fig2_Task5.fig', 'invisible');

% Task 6 - Virtual Twin
fig6_1 = openfig('Fig1_Task6.fig', 'invisible');
fig6_2 = openfig('Fig2_Task6.fig', 'invisible');

%% Extract data from Figure 1 (Angle plots)
% Task 4
ax4_1 = gca(fig4_1);
lines4_1 = findobj(ax4_1, 'Type', 'Line');
time4 = lines4_1(1).XData;
phi4 = lines4_1(1).YData;
phi_ref4 = lines4_1(2).YData;  % Assuming reference is second line

% Task 5
ax5_1 = gca(fig5_1);
lines5_1 = findobj(ax5_1, 'Type', 'Line');
time5 = lines5_1(1).XData;
phi5 = lines5_1(1).YData;
phi_ref5 = lines5_1(2).YData;

% Task 6
ax6_1 = gca(fig6_1);
lines6_1 = findobj(ax6_1, 'Type', 'Line');
time6 = lines6_1(1).XData;
phi6 = lines6_1(1).YData;
phi_ref6 = lines6_1(2).YData;

%% Extract data from Figure 2 (Control signal plots)
% Task 4
ax4_2 = gca(fig4_2);
lines4_2 = findobj(ax4_2, 'Type', 'Line');
u4 = lines4_2(1).YData;

% Task 5
ax5_2 = gca(fig5_2);
lines5_2 = findobj(ax5_2, 'Type', 'Line');
u5 = lines5_2(1).YData;

% Task 6
ax6_2 = gca(fig6_2);
lines6_2 = findobj(ax6_2, 'Type', 'Line');
u6 = lines6_2(1).YData;

% Close invisible figures
close(fig4_1); close(fig4_2);
close(fig5_1); close(fig5_2);
close(fig6_1); close(fig6_2);

%% Figure 1: Pendulum Angle Comparison
figure('Name', 'Task 7 - Angle Response Comparison', 'Position', [100 100 1200 700]);

% Plot reference (using Task 4 reference as baseline)
plot(time4, phi_ref4, 'k--', 'LineWidth', 2.5, 'DisplayName', 'Reference');
hold on;

% Plot actual angles from each task
plot(time4, phi4, 'b-', 'LineWidth', 2, 'DisplayName', 'Task 4 - Simulation');
plot(time5, phi5, 'r-', 'LineWidth', 2, 'DisplayName', 'Task 5 - Real Hardware');
plot(time6, phi6, 'g-', 'LineWidth', 2, 'DisplayName', 'Task 6 - Virtual Twin');

grid on;
xlabel('Time [s]', 'FontSize', 13, 'FontWeight', 'bold');
ylabel('Angle \phi [deg]', 'FontSize', 13, 'FontWeight', 'bold');
title('Pendulum Angle Response - PI-P Controller Comparison', 'FontSize', 15, 'FontWeight', 'bold');
legend('Location', 'best', 'FontSize', 12);
set(gca, 'FontSize', 11);

% Save figure
saveas(gcf, 'Task7_Comparison_Angle.png');
saveas(gcf, 'Task7_Comparison_Angle.fig');
print('Task7_Comparison_Angle', '-dpdf', '-fillpage');

%% Figure 2: Control Signal Comparison
figure('Name', 'Task 7 - Control Signal Comparison', 'Position', [100 100 1200 700]);

plot(time4, u4, 'b-', 'LineWidth', 2, 'DisplayName', 'Task 4 - Simulation');
hold on;
plot(time5, u5, 'r-', 'LineWidth', 2, 'DisplayName', 'Task 5 - Real Hardware');
plot(time6, u6, 'g-', 'LineWidth', 2, 'DisplayName', 'Task 6 - Virtual Twin');

% Add saturation limits
yline(60, 'k--', 'LineWidth', 1.5, 'DisplayName', 'Upper Limit (60)');
yline(0, 'k--', 'LineWidth', 1.5, 'DisplayName', 'Lower Limit (0)');

grid on;
xlabel('Time [s]', 'FontSize', 13, 'FontWeight', 'bold');
ylabel('Control Signal u', 'FontSize', 13, 'FontWeight', 'bold');
title('Actuator Command - PI-P Controller Comparison', 'FontSize', 15, 'FontWeight', 'bold');
legend('Location', 'best', 'FontSize', 12);
set(gca, 'FontSize', 11);

% Save figure
saveas(gcf, 'Task7_Comparison_Control.png');
saveas(gcf, 'Task7_Comparison_Control.fig');
print('Task7_Comparison_Control', '-dpdf', '-fillpage');

%% Combined Figure with Subplots
figure('Name', 'Task 7 - Comprehensive Comparison', 'Position', [50 50 1200 900]);

% Subplot 1: Angle Comparison
subplot(2,1,1);
plot(time4, phi_ref4, 'k--', 'LineWidth', 2.5); hold on;
plot(time4, phi4, 'b-', 'LineWidth', 2);
plot(time5, phi5, 'r-', 'LineWidth', 2);
plot(time6, phi6, 'g-', 'LineWidth', 2);
grid on;
xlabel('Time [s]', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Angle \phi [deg]', 'FontSize', 12, 'FontWeight', 'bold');
title('Pendulum Angle Response Comparison', 'FontSize', 14, 'FontWeight', 'bold');
legend('Reference', 'Task 4 - Simulation', 'Task 5 - Hardware', ...
       'Task 6 - Virtual Twin', 'Location', 'best', 'FontSize', 11);
set(gca, 'FontSize', 10);

% Subplot 2: Control Signal Comparison
subplot(2,1,2);
plot(time4, u4, 'b-', 'LineWidth', 2); hold on;
plot(time5, u5, 'r-', 'LineWidth', 2);
plot(time6, u6, 'g-', 'LineWidth', 2);
yline(60, 'k--', 'LineWidth', 1.5);
yline(0, 'k--', 'LineWidth', 1.5);
grid on;
xlabel('Time [s]', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Control Signal u', 'FontSize', 12, 'FontWeight', 'bold');
title('Actuator Command Comparison', 'FontSize', 14, 'FontWeight', 'bold');
legend('Task 4 - Simulation', 'Task 5 - Hardware', 'Task 6 - Virtual Twin', ...
       'Upper Limit', 'Lower Limit', 'Location', 'best', 'FontSize', 11);
set(gca, 'FontSize', 10);

% Save combined figure
saveas(gcf, 'Task7_Combined_Comparison.png');
saveas(gcf, 'Task7_Combined_Comparison.fig');
print('Task7_Combined_Comparison', '-dpdf', '-fillpage');

%% Calculate Performance Metrics
fprintf('\n========================================\n');
fprintf('   PERFORMANCE METRICS COMPARISON\n');
fprintf('========================================\n\n');

% Ensure all arrays are same length for comparison
min_length = min([length(time4), length(time5), length(time6)]);
time4 = time4(1:min_length);
phi4 = phi4(1:min_length);
phi_ref4 = phi_ref4(1:min_length);
u4 = u4(1:min_length);

time5 = time5(1:min_length);
phi5 = phi5(1:min_length);
phi_ref5 = phi_ref5(1:min_length);
u5 = u5(1:min_length);

time6 = time6(1:min_length);
phi6 = phi6(1:min_length);
phi_ref6 = phi_ref6(1:min_length);
u6 = u6(1:min_length);

% Calculate tracking errors
error4 = phi4 - phi_ref4;
error5 = phi5 - phi_ref5;
error6 = phi6 - phi_ref6;

% RMS Error
rms_error4 = sqrt(mean(error4.^2));
rms_error5 = sqrt(mean(error5.^2));
rms_error6 = sqrt(mean(error6.^2));

% Maximum absolute error
max_error4 = max(abs(error4));
max_error5 = max(abs(error5));
max_error6 = max(abs(error6));

% Mean absolute error
mae4 = mean(abs(error4));
mae5 = mean(abs(error5));
mae6 = mean(abs(error6));

fprintf('1. TRACKING ERROR ANALYSIS:\n');
fprintf('   %-20s | RMS Error | Max Error | Mean Abs Error\n', '');
fprintf('   %s\n', repmat('-', 1, 70));
fprintf('   %-20s | %9.4f | %9.4f | %14.4f deg\n', 'Task 4 (Simulation)', rms_error4, max_error4, mae4);
fprintf('   %-20s | %9.4f | %9.4f | %14.4f deg\n', 'Task 5 (Hardware)', rms_error5, max_error5, mae5);
fprintf('   %-20s | %9.4f | %9.4f | %14.4f deg\n\n', 'Task 6 (Virtual Twin)', rms_error6, max_error6, mae6);

% Control effort metrics
mean_u4 = mean(u4);
mean_u5 = mean(u5);
mean_u6 = mean(u6);

max_u4 = max(u4);
max_u5 = max(u5);
max_u6 = max(u6);

min_u4 = min(u4);
min_u5 = min(u5);
min_u6 = min(u6);

std_u4 = std(u4);
std_u5 = std(u5);
std_u6 = std(u6);

fprintf('2. CONTROL EFFORT ANALYSIS:\n');
fprintf('   %-20s | Mean  | Max   | Min   | Std Dev\n', '');
fprintf('   %s\n', repmat('-', 1, 70));
fprintf('   %-20s | %5.2f | %5.2f | %5.2f | %7.2f\n', 'Task 4 (Simulation)', mean_u4, max_u4, min_u4, std_u4);
fprintf('   %-20s | %5.2f | %5.2f | %5.2f | %7.2f\n', 'Task 5 (Hardware)', mean_u5, max_u5, min_u5, std_u5);
fprintf('   %-20s | %5.2f | %5.2f | %5.2f | %7.2f\n\n', 'Task 6 (Virtual Twin)', mean_u6, max_u6, min_u6, std_u6);

% Check for saturation
sat_count4 = s
