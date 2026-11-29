
% do not clear the workspace :-)

s = tf('s');

% enter the Laplace transfer function of your model
K = 9.99;   % overwrite the dummy values 9.99
T = 9.99;
G = K/(1+T*s); 

% calculate the model output
y = lsim(G,u,t); 

% plot v (system) and y (model) over t
figure
plot(t,v,t,y)
grid on
title("System Output vs. Model Output")
legend("phid System", "phid Model")

% calculate model fitness
fitPerc = 100 * (1 - goodnessOfFit(y, v, 'NRMSE') )

% calculate discrete model
T0 = 0.002;
Gd = c2d(G,T0,'zoh')

