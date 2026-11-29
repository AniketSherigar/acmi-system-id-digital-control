%% save variables to mat file

myTimeStr = datetime('now','Format','dMMM_HHmm');
myFilename = sprintf('Exp5_%s.mat',myTimeStr);

save(myFilename,'x','u','phi_deg_BRS', 'phi_deg_Phy', ...
    'xPrime','uPrime','phi_deg_BRS_Prime', 'phi_deg_Phy_Prime')
disp('... variables saved to ')
disp(myFilename)




