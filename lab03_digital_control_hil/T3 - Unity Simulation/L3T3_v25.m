close all; clear all; clc;

%% Task 6 Parameters
q0PI = 0.81706;  
q1PI = -0.81476; 
q0P = 0.030;   
Ts = 0.004;

%% Initialize Controller States
uPI_prev = 0;  
ePI_prev = 0;  

%% Initialize TCP Communication
tcp = tcpip('localhost', 10815, 'NetworkRole', 'client', 'TransferDelay', 'off');
fopen(tcp); 
tcp.TimeOut = 3;
fprintf('TCP connection established\n');
fprintf(tcp,'START\n'); 
flushoutput(tcp);

%% Create Timeseries Storage
u = [];       
deltax = [];  
phi = [];     
phid = [];    
phi_ref = []; 
t = [];       

%% Set Experiment Parameters
endTime = 120; 
tOffset = -1;

% IMPORTANT: Set slider position for DOWN
% Try different values: 0, 50, 100, 150, 200, or 250
deltax_fixed = 0;  % START WITH THIS - change if needed

fprintf('Slider position set to: %d\n', deltax_fixed);
fprintf('If slider doesn''t move DOWN, try: 100, 150, 200, or 250\n\n');

%% Control Loop
sample_count = 0;

while 1
    data = fgetl(tcp);
    
    if ~ischar(data) || isempty(data)
        break;
    end
    
    data = strrep(data,',','.');
    d = sscanf(data, '<PP><t>%f </t><PA>%f </PA><PAV>%f </PAV>');
    
    if length(d) < 3
        continue;
    end
    
    t_ = d(1);
    if (tOffset == -1)
        tOffset = t_;
        fprintf('Control loop started!\n\n');
    end
    t_ = t_ - tOffset;
    
    if (t_ >= endTime)
        break;
    end
    
    phi_ = d(2);     
    phid_ = d(3);    
    
    % Reference Trajectory
    if (t_ < 10)
        phi_ref_ = 25;
    elseif (t_ < 30)
        phi_ref_ = 40;
    elseif (t_ < 50)
        phi_ref_ = 30;
    elseif (t_ < 70)
        phi_ref_ = 45;
    elseif (t_ < 90)
        phi_ref_ = 35;
    else
        phi_ref_ = 25;
    end
    
    % Controller Calculation
    ePI_k = phi_ref_ - phi_;
    eP_k = phi_ref_ - phi_;
    
    uPI_k = uPI_prev + q0PI * ePI_k + q1PI * ePI_prev;
    uP_k = q0P * eP_k;
    u_ = uPI_k + uP_k;
    
    % Diagnostics for first 5 samples
    sample_count = sample_count + 1;
    if sample_count <= 5
        fprintf('Sample %d: t=%.2fs | phi=%.1f° | ref=%.1f° | u=%.1f\n', ...
                sample_count, t_, phi_, phi_ref_, u_);
    end
    
    % Saturation
    if u_ > 60
        u_ = 60;
    elseif u_ < 0
        u_ = 0;
    end
    
    deltax_ = deltax_fixed;  % Use the fixed slider position
    
    % Update states
    uPI_prev = uPI_k;
    ePI_prev = ePI_k;
    
    % Send to Unity
    str = sprintf('%f;%f', u_, deltax_);
    fprintf(tcp, str); 
    flushoutput(tcp);
    
    % Log data
    phi = [phi phi_]; 
    phid = [phid phid_]; 
    t = [t t_];
    u = [u u_]; 
    deltax = [deltax deltax_];
    phi_ref = [phi_ref phi_ref_];
    
    % Progress updates
    if mod(sample_count, 500) == 0
        fprintf('t=%.1fs | phi=%.1f° | ref=%.1f° | u=%.1f\n', t_, phi_, phi_ref_, u_);
    end
    
end

fprintf('\n=== Loop Ended ===\n');
fprintf('Total samples: %d\n', sample_count);

%% TCP Cleanup
fprintf(tcp,'EXIT\n'); 
flushoutput(tcp);
fclose(tcp);
delete(tcp);

%% Plot Results
if length(t) > 0
    figure;
    plot(t, phi_ref, 'r--', 'LineWidth', 1.5);
    hold on;
    plot(t, phi, 'b-', 'LineWidth', 1);
    xlabel('Time [s]');
    ylabel('Angle [deg]');
    legend('\phi_{ref}', '\phi (measured)', 'Location', 'best');
    title('Task 6: Angle Tracking - BRS Virtual Twin (PI-P Cascade)');
    grid on;
    
    figure;
    plot(t, u, 'k-', 'LineWidth', 1);
    hold on;
    yline(60, 'r--', 'Upper Limit');
    yline(0, 'r--', 'Lower Limit');
    xlabel('Time [s]');
    ylabel('Control Signal u');
    title('Task 6: Control Signal - BRS Virtual Twin');
    ylim([-5 65]);
    legend('u (control)', 'Location', 'best');
    grid on;
    
    fprintf('\n=== Task 6 Performance ===\n');
    fprintf('Sampling Time: %.1f ms\n', Ts*1000);
    fprintf('Parameters: q0PI=%.4f, q1PI=%.4f, q0P=%.4f\n', q0PI, q1PI, q0P);
    fprintf('Max control: %.2f, Min control: %.2f\n', max(u), min(u));
    fprintf('Avg error: %.2f deg, Max error: %.2f deg\n', mean(abs(phi_ref - phi)), max(abs(phi_ref - phi)));
    fprintf('========================\n');
else
    fprintf('No data collected!\n');
end
