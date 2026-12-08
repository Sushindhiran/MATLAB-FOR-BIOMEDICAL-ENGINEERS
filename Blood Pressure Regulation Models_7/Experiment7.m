%% EXPERIMENT 7
% Aim: To simulate simplified negative-feedback regulation of blood pressure and study disturbance rejection.

clear; close all; clc;
dt=0.01; t=0:dt:60;
Pref=100; P0=90; K=2; tau=5;
disturbance=zeros(size(t));
disturbance(t>=20 & t<=30)=-15;
P=zeros(size(t)); P(1)=P0;
control=zeros(size(t));
for k=2:length(t)
    errorSignal=Pref-P(k-1);
    control(k)=K*errorSignal;
    dPdt=(control(k)+disturbance(k)-(P(k-1)-Pref))/tau;
    P(k)=P(k-1)+dt*dPdt;
end
figure('Name','Blood Pressure Response');
plot(t,Pref*ones(size(t)),'k--','LineWidth',1.2); hold on;
plot(t,P,'LineWidth',1.2); grid on;
xlabel('Time (s)'); ylabel('Pressure (mmHg)');
title('Simplified Blood Pressure Regulation');
legend('Reference','Controlled pressure');
figure('Name','Control Signal');
plot(t,disturbance,'r','LineWidth',1.1); hold on;
plot(t,control,'b','LineWidth',1.1); grid on;
xlabel('Time (s)'); ylabel('Model amplitude');
title('Disturbance and Feedback Control');
legend('Disturbance','Control');
during=(t>=20 & t<=30);
fprintf('\n===== BP OBSERVATIONS =====\n');
fprintf('Reference BP = %.1f mmHg\n',Pref);
fprintf('Feedback gain = %.2f\n',K);
fprintf('Minimum BP during disturbance = %.2f mmHg\n',min(P(during)));
fprintf('Final BP = %.2f mmHg\n',P(end));
figure('Name','Gain Comparison'); hold on;
for Kg=[0.5 1 2 4]
    Pg=zeros(size(t)); Pg(1)=P0;
    for k=2:length(t)
        u=Kg*(Pref-Pg(k-1));
        dPg=(u+disturbance(k)-(Pg(k-1)-Pref))/tau;
        Pg(k)=Pg(k-1)+dt*dPg;
    end
    plot(t,Pg,'DisplayName',sprintf('K = %.1f',Kg));
end
yline(Pref,'k--','Reference'); grid on;
xlabel('Time (s)'); ylabel('Pressure (mmHg)');
title('Effect of Feedback Gain'); legend('Location','best');
