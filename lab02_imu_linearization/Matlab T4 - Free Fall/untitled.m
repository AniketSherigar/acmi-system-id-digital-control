load('Exp4_9Dec_0919.mat');   % Load your .mat file

% Convert to column vectors (optional but cleaner)
T = t(:);
PAx = PA(:);
PAy = PAD(:);

% Plot PA
figure;
plot(T, PAx, 'LineWidth', 1.2);
xlabel('Time (s)');
ylabel('Acceleration (g)');
title('Acceleration (PA)');
grid on;

% Plot PAD
figure;
plot(T, PAy, 'LineWidth', 1.2);
xlabel('Time (s)');
ylabel('Acceleration (g)');
title('Acceleration (PAD)');
grid on;
