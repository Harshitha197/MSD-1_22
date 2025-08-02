m = 3;    
k = 1;  
c = 0.5;

f = @(t) 0;
tspan = [0, 20]; 

ode = @(t, X) [X(2); (1/m) * (f(t) - c*X(2) - k*X(1))];

[t, X] = ode45(ode, tspan, [2; 0]);

s = X(:, 1);
v = X(:, 2);

figure;
subplot(3, 1, 1);
plot(t, s, 'LineWidth', 2);
xlabel('t');
ylabel('s');
title('System Response - Displacement');

subplot(3, 1, 2);
plot(t, v, 'LineWidth', 2);
xlabel('t');
ylabel('v');
title('System Response - Velocity');

subplot(3,1,3);
plot(t,X,'linewidth',2)
xlabel('Time');
ylabel('ODE Term');
title('ODE sol');


