% Details of the phyphox web api -> https://phyphox.org/wiki/index.php/Remote-interface_communication
% Make sure your device running this script and the smartphone running
% phyphox are using the same network -> a personal hotspot could be an
% option
% this script is intended to read the data from the experiment "Acceleration with g"
% to use other experiments change the buffer names accordingly

clear all; close all; clc;

ipAdress='http://192.168.1.165:8080/'; % (Android) enter the ipAdress of your smartphone
%ipAdress='http://141.100.130.65/'; % (iOS) enter the ipAdress of your smartphone

startStr='control?cmd=start';
stopStr='control?cmd=stop';
clearStr='control?cmd=clear';
getStr='get?';
cnfStr = 'config';
allStr = '=full';
optStr=weboptions('ContentType','json');

%these strings have to match the buffer names
XStr='accX';
YStr='accY';
ZStr='accZ';
TStr='acc_time';

%duration of measurement
StopTime = 10;

%receive the buffer names from current phyphox experiment
config=webread([ipAdress cnfStr],optStr);

disp('List of available data buffers:')
for i=1:length(config.buffers)
    % config.buffers:
    % iOS builds cell array
    % Android builds struct
    if iscell(class(config.buffers)), 'cell';
        disp(config.buffers{i}.name);    
    else
        disp(config.buffers(i).name);
    end
end
disp('---------------------------------');

fprintf('Running measurement for %d seconds\n', StopTime);

%clear phyphox buffer
[~]=webread([ipAdress clearStr],optStr);
%start experiment
[~]=webread([ipAdress startStr],optStr);
%wait 
pause(StopTime);
%stop experiment
[~]=webread([ipAdress stopStr],optStr);
%read the data from phyphox
data=webread([ipAdress getStr '&' XStr allStr '&' YStr allStr '&' ZStr allStr '&' TStr allStr],optStr);

%store data in arrays
X=data.buffer.(XStr).buffer(2:end);
Y=data.buffer.(YStr).buffer(2:end);
Z=data.buffer.(ZStr).buffer(2:end);
T=data.buffer.(TStr).buffer(2:end);

%plot the data
figure(Name='Accelerometer')
subplot(3,1,1);
plot(T,X);
xlabel('t (s)');
ylabel('a(m/s^2)')
title('X');

subplot(3,1,2);
plot(T,Y);
xlabel('t (s)');
ylabel('a(m/s^2)')
title('Y');

subplot(3,1,3);
plot(T,Z);
xlabel('t (s)');
ylabel('a(m/s^2)')
title('Z');

startTime = T(1);
endTime = T(end);
duration = endTime-startTime;

fprintf('Actual duration of measurement: %f seconds\n',duration);

%calculate the average sampling rate
avgSampleRate = 1/mean(diff(T));
fprintf('Sampling rate (avg.): %f Hz\n',avgSampleRate);