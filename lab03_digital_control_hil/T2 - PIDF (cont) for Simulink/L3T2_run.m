clc; clear all; close all

L3T2_myBRSparams

%% 2DO: set Controller Parameters (see slx for Controller structure)
Kp = 1.0;   % !!!!!!!!!!!!!!!!!!!!!!!!!!
Ki = 10.0;  % !!!!!!!!!!!!!!!!!!!!!!!!!!
Kd = 1.0;   % !!!!!!!!!!!!!!!!!!!!!!!!!!
Tf = 0.1;    % !!!!!!!!!!!!!!!!!!!!!!!!!!

%% Load Model so we can set more parameters
load_system('L3T2');

%% Select LIN or NL model
switchNL = '0'; switchLIN = '1';
switchChoice = switchLIN; % 2DO: set switch !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
set_param('L3T2/LinNLswitch','CurrentSetting',switchChoice);
% Copilot: rather 'sw' than 'CurrentSetting'
if switchChoice == switchNL
    myLNLstr = 'NL';
else
    myLNLstr = 'LIN';
end

%% Run Simulation, get Values
theSim = sim('L3T2.slx');
t = theSim.tout;
u = theSim.logsout.get('u').Values.Data;
phi = theSim.logsout.get('phiDeg').Values.Data;
phiRef = theSim.logsout.get('phiRefDeg').Values.Data;

%% Plot Results
figure
plot(t,phi,t,phiRef,'LineWidth',1.5)
grid on
legend('phi','phiRef')
ylabel(['Angle [deg]', '   (Selected Model: ', myLNLstr, ')']); xlabel('Time [sec]')
ylim([-1 40])
figure
plot(t,u,'black','LineWidth',1.5)
legend('u')
grid on
ylabel(['Controller Output [%]', '   (Selected Model: ', myLNLstr, ')']); xlabel('Time [sec]')
ylim([-5 65])

%% save data to file
myTimeStr = datetime('now','Format','dMMM_HHmm');
myFilename = sprintf('L3T2_%s_%s.mat',myLNLstr,myTimeStr);
save(myFilename,'t','phiRef','phi','u')
disp('... variables saved to ')
disp(myFilename)

