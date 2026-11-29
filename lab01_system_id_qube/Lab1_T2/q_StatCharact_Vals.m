clc; clear all; close all;

upos = [0.1  0.2  0.3  0.5    0.7    0.9 ...
                 1     3     5      7     9];
uneg = -upos;
u = [flip(uneg) upos];

vpos = [4 4 4 4 4 4 ...
             40 40 40 40 40];   % replace dummies with correct vals
vneg = [3 3 3 3 3 3 ...
             30 30 30 30 30]  * -1; 
v = [flip(vneg) vpos];

plot(u,v,"*red")
hold on

% getting k by using LS ...
% 

k = 99; % replace dummy with correct k

plot(0,0,"dblack")
grid on
plot(u,k*u,"--black")

