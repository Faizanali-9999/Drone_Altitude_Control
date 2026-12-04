clc;
clear;
close all;

%% DRONE ALTITUDE CONTROL - COMPARATIVE ANALYSIS

%% 1. Drone Parameters

m = 1.2;
b = 0.8;

G = tf(1,[m b 0]);

%% 2. Controller Parameters

% PI Controller
Kp_PI = 4;
Ki_PI = 2;

C_PI = pid(Kp_PI,Ki_PI);

% PD Controller
Kp_PD = 20;
Kd_PD = 5;

C_PD = pid(Kp_PD,0,Kd_PD);

% PID Controller
Kp_PID = 20;
Ki_PID = 10;
Kd_PID = 5;

C_PID = pid(Kp_PID,Ki_PID,Kd_PID);

%% 3. Closed Loop Systems

T_PI = feedback(C_PI*G,1);
T_PD = feedback(C_PD*G,1);
T_PID = feedback(C_PID*G,1);

%% 4. Simulation Parameters

t = 0:0.01:20;
target = 50;

[y_PI,t] = step(target*T_PI,t);
[y_PD,~] = step(target*T_PD,t);
[y_PID,~] = step(target*T_PID,t);

%% 5. Combined Response Graph

figure;

plot(t,y_PI,'LineWidth',2);
hold on;

plot(t,y_PD,'LineWidth',2);

plot(t,y_PID,'LineWidth',2);

yline(target,'--k','Target Altitude');

title('Comparison of PI, PD and PID Controllers');

xlabel('Time (Seconds)');
ylabel('Altitude (Metres)');

legend('PI Controller','PD Controller', ...
       'PID Controller','Target Altitude');

grid on;

%% 6. Performance Analysis

info_PI = stepinfo(T_PI);
info_PD = stepinfo(T_PD);
info_PID = stepinfo(T_PID);

%% 7. Display Comparison Table

Controller = {'PI';'PD';'PID'};

RiseTime = [info_PI.RiseTime;
            info_PD.RiseTime;
            info_PID.RiseTime];

SettlingTime = [info_PI.SettlingTime;
                info_PD.SettlingTime;
                info_PID.SettlingTime];

Overshoot = [info_PI.Overshoot;
             info_PD.Overshoot;
             info_PID.Overshoot];

SteadyStateError = [ ...
    abs(1-dcgain(T_PI))*target;
    abs(1-dcgain(T_PD))*target;
    abs(1-dcgain(T_PID))*target];

Results = table(Controller,RiseTime, ...
    SettlingTime,Overshoot,SteadyStateError);

disp('===== CONTROLLER PERFORMANCE COMPARISON =====');

disp(Results);

%% 8. Display Final Altitude

fprintf('\nFINAL ALTITUDE COMPARISON\n');

fprintf('PI  : %.4f metres\n',dcgain(T_PI)*target);
fprintf('PD  : %.4f metres\n',dcgain(T_PD)*target);
fprintf('PID : %.4f metres\n',dcgain(T_PID)*target);
