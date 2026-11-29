clc; clear all; close all;

%% Import your measurement (raw data)
load Exp5_9Dec_1110.mat

%% Params 
g = 9.81;
mb = 0.3; mr = 0.087; ms = 0.430; mbrs = mb+mr+ms;
lb = 0.473; lr = 0.5;

%% 5.2  --- Rotor Force F(u)

% Calculate F using eqn. (3)
Fr = sind(phi_deg_BRS)*g/lr*(x*ms+lb/2*mb+lr*mr);

% Plot phi(u) and F(u)
figure(1)
plot(u,phi_deg_BRS,'*red')
figure(2)
plot(u,Fr,'*magenta')

% Calculate F using eqn. (3)
FrPrime = sind(phi_deg_BRS_Prime)*g/lr*(xPrime*ms+lb/2*mb+lr*mr);

% Plot phi(u) and F(u)
figure(1)
hold on
plot(uPrime,phi_deg_BRS_Prime,'oblack')
xlabel('u [%]'); ylabel('phi [deg]'); grid on
legend('Slider up', 'Slider down', 'location', 'northwest')
figure(2)
hold on
plot(uPrime,FrPrime,'omagenta')
xlabel('u [%]'); ylabel('F [N]'); grid on
legend('Slider up', 'Slider down', 'location', 'northwest')

%% 5.3  ---  l(x) via experiment

% Calculate center of mass l from eqn. (1)
lofXgeom_x = (x*ms+lb/2*mb+lr*mr)/mbrs
lofXgeom_xPrime = (xPrime*ms+lb/2*mb+lr*mr)/mbrs

% Calculate center of mass l from eqn. (6)
lofXexp6_x = ms/mbrs*(x-xPrime)/(1-sind(phi_deg_BRS(5))/sind(phi_deg_BRS_Prime(5)))
lofXexp6_xPrime = ms/mbrs*(xPrime-x)/(1-sind(phi_deg_BRS_Prime(5))/sind(phi_deg_BRS(5)))

