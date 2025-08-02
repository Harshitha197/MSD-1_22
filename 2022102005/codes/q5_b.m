m = 3;
l = 2;      
b = 0.1;    
g = 9.81;   

F = @(t) sin(t);

tspan = [0, 10];  

ode = @(t, X) [X(2); -b/m*X(2) - g/l*sin(X(1)) + 1/m*F(t)];

x0 = 0;
u0 = 0;

% Call ode45 solver
[t, X] = ode45(ode, tspan, [x0; u0]);

% Post-process the results
theta = X(:, 1);
omega = X(:, 2);

% Plot the solution
figure;
subplot(3, 1, 1);
plot(t, theta, 'LineWidth', 2);
xlabel('t');
ylabel('Theta');
title('Simple Pendulum - Angular Displacement');

subplot(3, 1, 2);
plot(t, omega, 'LineWidth', 2);
xlabel('t');
ylabel('w');
title('Simple Pendulum - Angular Velocity');

subplot(3,1,3);
plot(t,X,'linewidth',2);
xlabel('time');
ylabel('ode term')
title('ode solver plot')









