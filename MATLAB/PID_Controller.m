clc;
clear;
close all;

%% DRONE ALTITUDE CONTROL USING PID CONTROLLER

%% 1. Drone Parameters

m = 1.2;
b = 0.8;

%% 2. Drone Transfer Function

G = tf(1,[m b 0]);

%% 3. PID Controller Parameters

Kp = 20;
Ki = 10;
Kd = 5;

C_PID = pid(Kp,Ki,Kd);

%% 4. Closed Loop System

T_PID = feedback(C_PID*G,1);

%% 5. Simulation Parameters

t = 0:0.01:20;
reference_altitude = 50;

%% 6. Calculate System Response

[y,t] = step(reference_altitude*T_PID,t);

%% 7. Plot Altitude Response

figure;

plot(t,y,'LineWidth',2);

hold on;

yline(reference_altitude,'--r','Target Altitude');

title('Drone Altitude Control Using PID Controller');

xlabel('Time (Seconds)');
ylabel('Altitude (Metres)');

legend('Actual Altitude','Desired Altitude');

grid on;

%% 8. Performance Analysis

info = stepinfo(T_PID);

final_value = dcgain(T_PID);

steady_state_error = abs(1-final_value)*reference_altitude;

fprintf('\n===== PID CONTROLLER RESULTS =====\n');

fprintf('Proportional Gain (Kp): %.2f\n',Kp);

fprintf('Integral Gain (Ki): %.2f\n',Ki);

fprintf('Derivative Gain (Kd): %.2f\n',Kd);

fprintf('Rise Time: %.4f seconds\n',info.RiseTime);

fprintf('Settling Time: %.4f seconds\n',info.SettlingTime);

fprintf('Overshoot: %.4f %%\n',info.Overshoot);

fprintf('Steady State Error: %.6f metres\n',steady_state_error);

fprintf('Final Altitude: %.4f metres\n', ...
    final_value*reference_altitude);