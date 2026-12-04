clc;
clear;
close all;

%% DRONE ALTITUDE CONTROL USING PI CONTROLLER

%% 1. Drone Parameters

m = 1.2;
b = 0.8;

%% 2. Drone Transfer Function

num = 1;
den = [m b 0];

G = tf(num, den);

%% 3. PI Controller Parameters

Kp = 4;
Ki = 2;

C_PI = pid(Kp, Ki);

%% 4. Closed Loop System

T_PI = feedback(C_PI*G, 1);

%% 5. Simulation Parameters

t = 0:0.01:20;
reference_altitude = 50;

%% 6. Calculate System Response

[y, t] = step(reference_altitude*T_PI, t);

%% 7. Plot Altitude Response

figure;

plot(t, y, 'LineWidth', 2);

hold on;

yline(reference_altitude, '--r', 'Target Altitude');

title('Drone Altitude Control Using PI Controller');

xlabel('Time (Seconds)');
ylabel('Altitude (Metres)');

legend('Actual Altitude', 'Desired Altitude');

grid on;

%% 8. Performance Analysis

info = stepinfo(T_PI);

final_value = dcgain(T_PI);

steady_state_error = abs(1 - final_value)*reference_altitude;

fprintf('\n===== PI CONTROLLER RESULTS =====\n');

fprintf('Proportional Gain (Kp): %.2f\n', Kp);

fprintf('Integral Gain (Ki): %.2f\n', Ki);

fprintf('Rise Time: %.4f seconds\n', info.RiseTime);

fprintf('Settling Time: %.4f seconds\n', info.SettlingTime);

fprintf('Overshoot: %.4f %%\n', info.Overshoot);

fprintf('Steady State Error: %.6f metres\n', steady_state_error);

fprintf('\nFinal Altitude: %.4f metres\n', ...
    final_value*reference_altitude);