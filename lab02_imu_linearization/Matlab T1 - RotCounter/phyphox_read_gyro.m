%% Real-time Phyphox chair experiment in MATLAB
% Make sure Phyphox remote access is enabled on your phone.
% Note the IP address shown in Phyphox (e.g. http://192.168.0.42:8080)

clear all; close all; clc;

ipAdress='http://192.168.1.165:8080/'; % (Android) enter the ipAdress of your smartphone
%ipAdress='http://192.168.178.91/'; % (iOS) enter the ipAdress of your smartphone

startStr='control?cmd=start';
stopStr='control?cmd=stop';
clearStr='control?cmd=clear';
getStr='get?';
cnfStr = 'config';
allStr = '=full';
optStr=weboptions('ContentType','json');

% these strings have to match the buffer names
XStr='gyrX';
YStr='gyrY';
ZStr='gyrZ';
TStr='gyr_time';

% duration of measurement
StopTime = 10;

% receive the buffer names from current phyphox experiment
config=webread([ipAdress cnfStr],optStr);

disp('List of available data buffers:')
for i=1:length(config.buffers)
    if iscell(class(config.buffers)), 'cell';
        disp(config.buffers{i}.name);    
    else
        disp(config.buffers(i).name);
    end
end
disp('---------------------------------');

fprintf('Running measurement for %d seconds\n', StopTime);

% clear phyphox buffer
[~]=webread([ipAdress clearStr],optStr);
% start experiment
[~]=webread([ipAdress startStr],optStr);
% wait 
pause(StopTime);
% stop experiment
[~]=webread([ipAdress stopStr],optStr);
% read the data from phyphox
data=webread([ipAdress getStr '&' XStr allStr '&' YStr allStr '&' ZStr allStr '&' TStr allStr],optStr);

% store data in arrays
X=data.buffer.(XStr).buffer(2:end);
Y=data.buffer.(YStr).buffer(2:end);
Z=data.buffer.(ZStr).buffer(2:end);   % angular velocity around Z-axis (rad/s)
T=data.buffer.(TStr).buffer(2:end);   % time in seconds

% plot the data
figure(Name='Gyroscope')
subplot(3,1,1);
plot(T,X);
xlabel('t (s)');
ylabel('\omega_X (rad/s)')
title('Gyro X');

subplot(3,1,2);
plot(T,Y);
xlabel('t (s)');
ylabel('\omega_Y (rad/s)')
title('Gyro Y');

subplot(3,1,3);
plot(T,Z);
xlabel('t (s)');
ylabel('\omega_Z (rad/s)')
title('Gyro Z');

startTime = T(1);
endTime = T(end);
duration = endTime-startTime;

fprintf('Actual duration of measurement: %f seconds\n',duration);

% calculate the average sampling rate
avgSampleRate = 1/mean(diff(T));
fprintf('Sampling rate (avg.): %f Hz\n',avgSampleRate);

% ---- NEW SECTION: Calculate angular displacement and turns ----
% Integrate angular velocity (Z-axis) to get angular displacement
phid_rad = cumtrapz(T, Z);   % radians

% Calculate number of turns
num_turns = phid_rad(end) / (2*pi);
fprintf('The chair completed approximately %.2f turns.\n', num_turns);

% Save results
t = T;   % rename for clarity
save myMeasurements.mat phid_rad t

% plot angular displacement
figure(Name='Angular displacement')
plot(t, phid_rad);
xlabel('t (s)');
ylabel('\phi (rad)');
title('Angular displacement over time');