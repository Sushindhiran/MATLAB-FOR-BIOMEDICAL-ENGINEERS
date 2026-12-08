%% EXPERIMENT 6
% Aim: To simulate simplified cardiac activation and pressure dynamics in MATLAB.

clear; close all; clc;
HR=72; tau=0.20; Tend=10; dt=0.001;
baseline=40; peak=120;
t=0:dt:Tend; f=HR/60;
activation=0.5*(1+square(2*pi*f*t,20));
P=zeros(size(t)); P(1)=baseline;
for k=2:length(t)
    target=baseline+(peak-baseline)*activation(k);
    dPdt=(target-P(k-1))/tau;
    P(k)=P(k-1)+dt*dPdt;
end
figure('Name','Cardiac Activation');
plot(t,activation,'LineWidth',1.1); grid on;
xlabel('Time (s)'); ylabel('Activation');
title('Simplified Cardiac Activation');
figure('Name','Simulated Pressure');
plot(t,P,'LineWidth',1.2); grid on;
xlabel('Time (s)'); ylabel('Pressure (mmHg)');
title('Simplified Heart Dynamics');
fprintf('\n===== HEART DYNAMICS OBSERVATIONS =====\n');
fprintf('Heart rate = %.1f bpm\n',HR);
fprintf('Time constant = %.3f s\n',tau);
fprintf('Mean pressure = %.2f mmHg\n',mean(P));
fprintf('Maximum pressure = %.2f mmHg\n',max(P));
fprintf('Minimum pressure = %.2f mmHg\n',min(P));
figure('Name','Heart Rate Comparison'); hold on;
for h=[60 72 90]
    a2=0.5*(1+square(2*pi*(h/60)*t,20));
    plot(t,a2,'DisplayName',sprintf('%d bpm',h));
end
grid on; xlabel('Time (s)'); ylabel('Activation');
title('Effect of Heart Rate'); legend('Location','best');
