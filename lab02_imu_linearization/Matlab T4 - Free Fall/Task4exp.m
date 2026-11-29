close all;
clear all;
clc;

tcp = tcpip('localhost', 10815, 'NetworkRole', 'client', 'TransferDelay', 'off');
fopen(tcp);
tcp.TimeOut = 3;

%send to PP-simulator
fprintf(tcp,'START\n');
flushoutput(tcp);

endTime = 40;

PA = zeros(1,endTime*1000);
PAD = zeros(1,endTime*1000);
u = zeros(1,endTime*1000);
t = zeros(1,endTime*1000);

x_ = 0;
u_ = 0;

ipocounter = 0;

tic;

while toc < endTime
    ipocounter = ipocounter + 1;
    %read data from PP-simulator
    data = fgetl(tcp);
    if isempty(data)
        break;
    end
    %extract data from xml-string
    data = strrep(data,',','.');
    d = sscanf(data, '<PP><t>%f </t><PA>%f </PA><PAV>%f </PAV><u>%f </u>');
    
    t_ = d(1); %timestamp form PP-simulator
    PA_ = d(2); %angle of primary Pendulum
    PAD_ = d(3); %angle of primary Pendulum
    u_ = d(4);
        
    %store timeseries of measured positions
    %PA = [PA PA_];
    %PAD = [PAD PAD_];

    PA(ipocounter) = PA_;
    PAD(ipocounter) = PAD_;
    u(ipocounter) = u_;
    t(ipocounter) = t_;
    
    %send to PP-simulator
    str = sprintf('%f;%f', u_, x_);
    fprintf(tcp,str);

    %store time
    %t = [t t_];
    flushoutput(tcp);
end

fprintf(tcp,'EXIT\n');
flushoutput(tcp);

PA = PA(1:ipocounter);
PAD = PAD(1:ipocounter);
t = t(1:ipocounter);

figure
title('Position [deg]')
plot(t, PA);
hold on;
grid on;

figure
title('Velocity [deg/s]')
plot(t, PAD);
hold on;
grid on;

clear u_;
clear x_;
clear t_;
clear PA_;
clear PAD_;
clear ipocounter;
clear d;
clear data;
clear str;
clear tcp;
clear endTime;