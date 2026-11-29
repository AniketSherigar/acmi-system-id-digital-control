%% Extract and Compare from Existing Figures
% Note: This is less accurate but works if you don't have raw data

% Load your existing figures
fig4_1 = imread('D:\HDA Documents\ACMI Lab Documents\Lab 3\Lab3 Prep and Main Tasks-20251216\Task7\Task4_grp1.png');
fig5_1 = imread('D:\HDA Documents\ACMI Lab Documents\Lab 3\Lab3 Prep and Main Tasks-20251216\Task7\Task5_grp1.png');
fig6_1 = imread('D:\HDA Documents\ACMI Lab Documents\Lab 3\Lab3 Prep and Main Tasks-20251216\Task7\Task6_grp1.png');

% Create comparison by placing images side by side
figure('Name', 'Visual Comparison - Angle Response', 'Position', [50 50 1800 500]);

subplot(1,3,1);
imshow(fig4_1);
title('Task 4 - Simulation', 'FontSize', 12);

subplot(1,3,2);
imshow(fig5_1);
title('Task 5 - Real Hardware', 'FontSize', 12);

subplot(1,3,3);
imshow(fig6_1);
title('Task 6 - Virtual Twin', 'FontSize', 12);

saveas(gcf, 'Task7_Visual_Comparison_Angles.png');

% Repeat for control signals (Figure 2)
fig4_2 = imread('D:\HDA Documents\ACMI Lab Documents\Lab 3\Lab3 Prep and Main Tasks-20251216\Task7\Task4_grp2.png');
fig5_2 = imread('D:\HDA Documents\ACMI Lab Documents\Lab 3\Lab3 Prep and Main Tasks-20251216\Task7\Task5_grp2.png');
fig6_2 = imread('D:\HDA Documents\ACMI Lab Documents\Lab 3\Lab3 Prep and Main Tasks-20251216\Task7\Task6_grp2.png');

figure('Name', 'Visual Comparison - Control Signal', 'Position', [50 50 1800 500]);

subplot(1,3,1);
imshow(fig4_2);
title('Task 4 - Simulation', 'FontSize', 12);

subplot(1,3,2);
imshow(fig5_2);
title('Task 5 - Real Hardware', 'FontSize', 12);

subplot(1,3,3);
imshow(fig6_2);
title('Task 6 - Virtual Twin', 'FontSize', 12);

saveas(gcf, 'Task7_Visual_Comparison_Control.png');
