
% Set Model Params
b0 = 1;
a0 = 1;
a1 = 1;
a2 = 1;

% Calc and Set Controller Params
q0_pi = 1; 
q1_pi = 1;

q0_p = 1;

% Run Simulation, get Values
theSim = sim('L3T4_PIxP.slx');
t = theSim.tout;
u = theSim.logsout.get('u').Values.Data;
phi = theSim.logsout.get('phi').Values.Data;
phiRef = theSim.logsout.get('phiRef').Values.Data;

% Plot Results
figure
plot(t,phi,t,phiRef,'LineWidth',1.5)
grid on
figure
plot(t,u,'black','LineWidth',1.5)
grid on