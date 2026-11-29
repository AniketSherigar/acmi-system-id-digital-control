close all; clear all; clc;

%% Initialize TCP Communication
tcp = tcpip('localhost', 10815, 'NetworkRole', 'client', 'TransferDelay', 'off');
fopen(tcp); 
tcp.TimeOut = 3;

% Send to already running PropPendulum simulator
fprintf(tcp,'START\n'); 
flushoutput(tcp);

%% Create Timeseries Storage
u = [];          % actuator (rotor)
deltax = [];     % actuator (slide)
phi = [];        % pendulum angle
phid = [];       % angular velocity
t = [];          % time vector
phi_ref = [];    % reference signal

%% Set Experiment Parameters
endTime = 120;
tOffset = -1;
tic;   % start wall clock timer

%% ================== CONTROLLER PARAMETERS (FROM TASK 4) ==================
q0_PI = 8.17;      % paste from Task 4
q1_PI = -8.14;     % paste from Task 4
q0_P  = 0.30;      % paste from Task 4
Ts = 0.004;        % 4 ms sampling time (Task 6 requirement)

%% ================== SLIDER PARAMETERS ==================
slider_DOWN = 0;   % Slider down position
slider_UP = 1;     % Slider up position
slider_switch_time = 60;  % Time to switch slider from DOWN to UP

% Memory variables
e_phi_prev = 0;
u_PI_prev  = 0;

%% ================== CONTROL LOOP ==================
while 1
    %% Read Data from Simulator (t_, phi_, phid_)
    data = fgetl(tcp);
    if isempty(data)
        break;
    end
    
    data = strrep(data,',','.');
    d = sscanf(data, '<PP><t>%f </t><PA>%f </PA><PAV>%f </PAV>');
    
    t_ = d(1);
    if (tOffset == -1)
        tOffset = t_;
    end
    
    t_ = t_ - tOffset;
    if (t_ >= endTime)
        break;
    end
    
    phi_  = d(2);    % pendulum angle (deg)
    phid_ = d(3);    % angular velocity
    
    %% ================== REFERENCE PROFILE (TASK 2) ==================
    % Time-based reference signal matching your graph
    if t_ < 10
        phi_ref_ = 0;
    elseif t_ < 20
        phi_ref_ = 25;
    elseif t_ < 30
        phi_ref_ = 15;
    elseif t_ < 40
        phi_ref_ = 25;
    elseif t_ < 50
        phi_ref_ = 35;
    elseif t_ < 60
        phi_ref_ = 25;
    elseif t_ < 70
        phi_ref_ = 15;
    elseif t_ < 80
        phi_ref_ = 25;
    elseif t_ < 90
        phi_ref_ = 35;
    elseif t_ < 100
        phi_ref_ = 25;
    else
        phi_ref_ = 0;
    end
    
    %% ================== SLIDER POSITION ==================
    % Start with slider DOWN, then switch to UP at slider_switch_time
    if t_ < slider_switch_time
        deltax_ = slider_DOWN;  % Slider DOWN
    else
        deltax_ = slider_UP;    % Slider UP
    end
    
    %% ================== TASK 6 CONTROLLER ==================
    % -------- Outer PI Controller --------
    e_phi = phi_ref_ - phi_;
    u_PI = u_PI_prev + q0_PI * e_phi + q1_PI * e_phi_prev;
    
    % -------- Inner P Controller --------
    u_ = q0_P * (u_PI - phid_);
    
    % -------- Saturation (0 <= u <= 60) --------
    if u_ > 60
        u_ = 60;
    elseif u_ < 0
        u_ = 0;
    end
    
    % -------- Update Memory --------
    e_phi_prev = e_phi;
    u_PI_prev  = u_PI;
    
    %% Send Controller Output to Simulator
    str = sprintf('%f;%f', u_, deltax_);
    fprintf(tcp, str); 
    flushoutput(tcp);
    
    %% Append Values to Timeseries Vectors
    phi     = [phi phi_];
    phid    = [phid phid_];
    t       = [t t_];
    u       = [u u_];
    deltax  = [deltax deltax_];
    phi_ref = [phi_ref phi_ref_];  % Store reference for plotting
end

%% Timing Info
wallClockTime = toc;

%% TCP Cleanup
fprintf(tcp,'EXIT\n'); 
flushoutput(tcp);
delete(tcp); 
clear tcp;

unityTime = t(end) - t(1);
dt = diff(t);

%% ================== Plot Results (Task 6.2) ==================

% Figure 1: Pendulum Angle with Reference
figure('Position', [100 400 900 400])
plot(t, phi, 'b', 'LineWidth', 1.5)
hold on
plot(t, phi_ref, 'r', 'LineWidth', 1.5)
xline(slider_switch_time, '--g', 'Slider UP', 'LineWidth', 1.5, 'LabelVerticalAlignment', 'bottom')
hold off
grid on
xlabel('Time [s]', 'FontSize', 11)
ylabel('Angle \phi [deg]', 'FontSize', 11)
title('Pendulum Angle Response - Task 6 (Slider: DOWN \rightarrow UP)', 'FontSize', 12)
legend('\phi (actual)', '\phi_{ref} (reference)', 'Location', 'best')
xlim([0 endTime])
ylim([-5 40])

% Figure 2: Control Signal
figure('Position', [100 50 900 400])
plot(t, u, 'k', 'LineWidth', 1.5)
hold on
xline(slider_switch_time, '--g', 'Slider UP', 'LineWidth', 1.5, 'LabelVerticalAlignment', 'top')
hold off
grid on
xlabel('Time [s]', 'FontSize', 11)
ylabel('Control Signal u', 'FontSize', 11)
title('Actuator Command - Task 6', 'FontSize', 12)
xlim([0 endTime])
ylim([0 65])

% Figure 3: Slider Position
figure('Position', [100 -300 900 250])
plot(t, deltax, 'm', 'LineWidth', 2)
grid on
xlabel('Time [s]', 'FontSize', 11)
ylabel('Slider Position', 'FontSize', 11)
title('Slider Position (0 = DOWN, 1 = UP)', 'FontSize', 12)
xlim([0 endTime])
ylim([-0.2 1.2])
yticks([0 1])
yticklabels({'DOWN', 'UP'})

%% Display Timing Information
fprintf('\n=== Timing Analysis ===\n')
fprintf('Wall clock time: %.2f s\n', wallClockTime)
fprintf('Unity simulation time: %.2f s\n', unityTime)
fprintf('Number of samples: %d\n', length(t))
fprintf('Average sampling time: %.4f s\n', mean(dt))
fprintf('Max sampling time: %.4f s\n', max(dt))
fprintf('Min sampling time: %.4f s\n', min(dt))
