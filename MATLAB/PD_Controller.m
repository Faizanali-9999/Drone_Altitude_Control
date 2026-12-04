clc;
clear;
close all;

%% DRONE ALTITUDE CONTROL USING PD CONTROLLER

%% 1. Drone Parameters

m = 1.2;
b = 0.8;

%% 2. Drone Transfer Function

G = tf(1,[m b 0]);

%% 3. PD Controller

Kp = 20;
Kd = 5;

C_PD = pid(Kp,0,Kd);

%% 4. Closed Loop System

T_PD = feedback(C_PD*G,1);

%% 5. Simulation

t = 0:0.01:20;
reference_altitude = 50;

[y,t] = step(reference_altitude*T_PD,t);

%% 6. Plot Response

figure;

plot(t,y,'LineWidth',2);

hold on;

yline(reference_altitude,'--r','Target Altitude');

title('Drone Altitude Control Using PD Controller');

xlabel('Time (Seconds)');
ylabel('Altitude (Metres)');

legend('Actual Altitude','Desired Altitude');

grid on;

%% 7. Performance Analysis

info = stepinfo(T_PD);

final_value = dcgain(T_PD);

steady_state_error = abs(1-final_value)*reference_altitude;

fprintf('\n===== PD CONTROLLER RESULTS =====\n');

fprintf('Proportional Gain (Kp): %.2f\n',Kp);

fprintf('Derivative Gain (Kd): %.2f\n',Kd);

fprintf('Rise Time: %.4f seconds\n',info.RiseTime);

fprintf('Settling Time: %.4f seconds\n',info.SettlingTime);

fprintf('Overshoot: %.4f %%\n',info.Overshoot);

fprintf('Steady State Error: %.6f metres\n',steady_state_error);

fprintf('Final Altitude: %.4f metres\n', ...
    final_value*reference_altitude);