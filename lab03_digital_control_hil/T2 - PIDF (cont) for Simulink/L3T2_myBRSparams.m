%% 2DO: set the BRS parameters you found (Slider DOWN)

b0 = 0.0306; % !!!!!!!!!!!!!!!!!!!!!!!!!!
a0 = 2.5570; % !!!!!!!!!!!!!!!!!!!!!!!!!!
a1 = 0.0039; % !!!!!!!!!!!!!!!!!!!!!!!!!!
a2 = 0.0938; % !!!!!!!!!!!!!!!!!!!!!!!!!!

phiOPdeg = 25; % Operating Point in degrees
fprintf('Operating Point: %2.0f [deg]\n',phiOPdeg)

phiOP = phiOPdeg/180*pi;
b0L = b0;
a0L = a0*cos(phiOP);
a1L = a1;
a2L = a2;

