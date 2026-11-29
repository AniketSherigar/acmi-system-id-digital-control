close all; clear all; clc;

%% Initialize TCP Communication

% setting up communication
tcp = tcpip('localhost', 10815, 'NetworkRole', 'client', 'TransferDelay', 'off');
fopen(tcp); tcp.TimeOut = 3;

% send to already running PropPendulum simulator
fprintf(tcp,'START\n'); flushoutput(tcp);

%%
%% Create Timeseries Storage

% convention: "varName_" is last value (scalar) 
% that is appended to "varName" vector
u = []; % vector for actuator (rotor) values
deltax = []; % vector for actuator (slide) values
phi = []; % vector for sensor (pendulum angle) values
phid = []; % vector for sensor (angular velocity) values
t = []; % vector for time values

%%
%% Set Experiment Parameters
endTime = 120; tOffset = -1;

%%

while 1 % Control Loop

    %% Read Data from Simulator (t_, phi_, phid_)

    % read xml data from simulator
    data = fgetl(tcp); % waiting here until data comes in
    if isempty(data)
        break;
    end
    
    % extract data from xml-string
    data = strrep(data,',','.');
    d = sscanf(data, '<PP><t>%f </t><PA>%f </PA><PAV>%f </PAV>');
    
    t_ = d(1); % timestamp from simulator
    if (tOffset == -1)
        tOffset = t_ % do this only once
    end
    t_ = t_ - tOffset;

    if (t_ >= endTime)
        break;
    end

    phi_ = d(2); % angle of pendulum in degrees
    phid_ = d(3); % angular velocity of pendulum
    
    %% 
    %% Calculate Controller Output (u_ and deltax_)
    
    % Task 3: Open Loop 
    if (t_ < 0)
        u_ = 0;
        deltax_ = 0;
    elseif (t_ < 10)
        u_ = 5;
        deltax_ = 50;
    elseif (t_ < 20)
        u_ = 10;
        deltax_ = 100;
    elseif (t_ < 40)
        u_ = 20;
        deltax_ = 150;
    elseif (t_ < 60)
        u_ = 30;
        deltax_ = 200;
    elseif (t_ < 80)
        u_ = 40;
        deltax_ = 250;
    elseif (t_ < 100)
        u_ = 50;
        deltax_ = 250;
    else
        u_ = 0;
        deltax_ = 0;
    end       
    
    %%
    %% Send Controller Output to Simulator (u_ and deltax_)

    str = sprintf('%f;%f', u_, deltax_);
    fprintf(tcp,str); flushoutput(tcp);
    
    %%
    %% Append Values to Timeseries Vectors
    
    phi = [phi phi_]; phid = [phid phid_]; t = [t t_];
    u = [u u_]; deltax = [deltax deltax_];
   
    %%

end % Control Loop ends

%% TCP  Cleanup
fprintf(tcp,'EXIT\n'); flushoutput(tcp);
delete(tcp); clear tcp;

%%
%% Plot Results
figure
plot(t, u, 'black') 
legend('u (Propeller)', 'Location','northwest')
grid on
figure
plot(t, phi)
legend('Pendulum Angle [deg]', 'Location','southwest')
grid on



