%% save PA PAD t u vectors to mat file

myTimeStr = datetime('now','Format','dMMM_HHmm');
myFilename = sprintf('Exp6_%s.mat',myTimeStr);

save(myFilename,'PA','PAD','t')
disp('... variables saved to ')
disp(myFilename)




