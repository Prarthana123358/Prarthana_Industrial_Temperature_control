clc
clear
close all

% Process Parameters
Kp_process = 2.0;
tau = 60;
theta = 10;

% Transfer Function
s = tf('s');

Gp_nodelay = Kp_process/(tau*s + 1);

% Pade Approximation for Delay
[num,den] = pade(theta,1);
delay_tf = tf(num,den);

Gp = Gp_nodelay * delay_tf;

% PI Controller
Kc = 1.0;
Ki = 0.01;

Kpi = pid(Kc,Ki);

% Closed Loop System
Gloop = series(Kpi,Gp);
Gcl = feedback(Gloop,1);

% Plot Responses
figure

subplot(2,1,1)
step(Gp)
grid on
title('Open Loop Response')

subplot(2,1,2)
step(Gcl)
grid on
title('Closed Loop Response with PI Controller')

% Performance Parameters
Sinfo_open = stepinfo(Gp)

Sinfo_closed = stepinfo(Gcl)

% Steady State Gain
final_gain = dcgain(G