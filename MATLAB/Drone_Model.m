clc;
clear;
close all;

%% DRONE ALTITUDE CONTROL SYSTEM
% Project: PI, PD and PID Controller Design

%% Step 1: Define Drone Parameters

m = 1.2;       % Drone mass (kg)
b = 0.8;       % Vertical damping coefficient (Ns/m)
g = 9.81;      % Gravitational acceleration (m/s^2)

%% Step 2: Define Drone Transfer Function

num = 1;
den = [m b 0];

G = tf(num, den);

disp('Drone Transfer Function:');
G

%% Step 3: Define Simulation Parameters

t = 0:0.01:20;
target_altitude = 50;

%% Step 4: Open Loop Response

figure;

step(G, t);

title('Open Loop Drone Altitude Response');
xlabel('Time (seconds)');
ylabel('Altitude Response');
grid on;

%% Step 5: Display Drone Parameters

fprintf('\nDRONE PARAMETERS\n');
fprintf('Mass: %.2f kg\n', m);
fprintf('Damping: %.2f Ns/m\n', b);
fprintf('Gravity: %.2f m/s^2\n', g);
fprintf('Target Altitude: %.2f m\n', target_altitude);