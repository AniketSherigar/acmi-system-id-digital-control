clc; clear all; close all;

% YOU NEED TO OVERWRITE ALL THE FUNNY VALUES like "99.99"

% slider position up
x = 0.09; % [m] 

u =                     [ 0,     6,       10,       20,       30,       40,       50,        60, 32,40      ];
phi_deg_BRS = [ 0, 0,  1.5,  9.5,  21.5,  35.00,  53.5,  85.66, 20, 30       ]; % BRS sensor
phi_deg_Phy = [ 0,  0.4,  2.3,  10.5,  23.15,  38.70,  57.9,  82.66,20,30  ]; % Phyphox inclinometer

% switch slider position downwards
xPrime = 0.34;

uPrime =                       [0,  6,   10,   20,  30,   40,  50,    60,  70,   80  ,  43, 55];
phi_deg_BRS_Prime = [ 0,   0,   0.7,   5.2,    12,     20.2,    28.6,  35.8,  46.7, 58.5,20,30  ]; % BRS sensor
phi_deg_Phy_Prime = [ 0,  0.2,  1.3,   6.3,    13,     21.8,    29.85,   39.33, 51.66, 63.66,20,30  ]; % Phyphox inclinometer

% save your measurements: RUN THIS FILE
saveExperiment5
clear all

