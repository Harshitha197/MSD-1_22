clear all;
clc

%% Link lengths
r1 = 10;  % Length of link 1 (fixed link)
r2 = 4;  % Length of link 2 (crank)
r3 = 7;  % Length of link 3 (connecting rod)
r4 = 8;  % Length of link 4 (rocker)


%% Input angles
theta2 = 0:0.1:2*pi;
theta1 = 0;

Ax = zeros(size(theta2));
Ay = zeros(size(theta2));
Bx = zeros(size(theta2));
By = zeros(size(theta2));
Box = zeros(size(theta2));
Boy = zeros(size(theta2));
Px1 = zeros(size(theta2));
Py1 = zeros(size(theta2));
Cx = zeros(size(theta2));
Cy = zeros(size(theta2));
Px2 = zeros(size(theta2));
Py2 = zeros(size(theta2));
theta5 = zeros(size(theta2));
theta6 = zeros(size(theta2));

for i = 1:length(theta2)
    %% Mathematical equations
    k1 = r1/r2;
    k2 = r1/r4;
    k3 = ((r1*r1)+(r2*r2)+(r4*r4)-(r3*r3))/(2*r1*r2);
    k4 = r1/r3;
    k5 = (-(r1*r1)-(r2*r2)+(r4*r4)-(r3*r3))/(2*r3*r2);

    A = cos(theta2(i))-k1-k2*cos(theta2(i))+k3;
    B = -2*sin(theta2(i));
    C = k1-(k2+1)*cos(theta2(i))+k3;
    D = cos(theta2(i))-k1+k4*cos(theta2(i))+k5;
    E = -2*sin(theta2(i));
    F = k1+(k4-1)*cos(theta2(i))+k5;

    discriminant1 = B.^2 - 4.*A.*C;
    discriminant2 = E.^2 - 4.*D.*F;

    % Check if roots are complex, skip the iteration
    if any(discriminant1 < 0) || any(discriminant2 < 0)
        fprintf('Complex roots encountered. Skipping iteration.\n');
        continue;
    end

    % Calculate both possible angles for theta3
    theta31 = 2 * atan(sqrt((-B + sqrt(discriminant1)) / (2*A)));
    theta32 = 2 * atan(sqrt((-B - sqrt(discriminant1)) / (2*A)));

    % Calculate both possible angles for theta4
    theta41 = 2 * atan(sqrt((-E + sqrt(discriminant2)) / (2*D)));
    theta42 = 2 * atan(sqrt((-E - sqrt(discriminant2)) / (2*D)));

    % Choose the real angles for theta3 and theta4
    if isreal(theta31) && isreal(theta32)
        theta3 = theta31;  % Choose one of the real angles
    else
        theta3 = theta32;
    end

    if isreal(theta41) && isreal(theta42)
        theta4 = theta41;  % Choose one of the real angles
    else
        theta4 = theta42;
    end

    theta5(i) = theta3 + atan2(Py1(i) - By(i), Px1(i) - Bx(i));
    theta6(i) = theta4 + atan2(Py2(i) - By(i), Px2(i) - Bx(i));

    % Ensure that theta5 is between r3 and r5
    while theta5(i) < 0
        theta5(i) = theta5(i) + 2*pi;
    end
    while theta5(i) > 2*pi
        theta5(i) = theta5(i) - 2*pi;
    end

    % Ensure that theta6 is between r3 and r6
    while theta6(i) < 0
        theta6(i) = theta6(i) + 2*pi;
    end
    while theta6(i) > 2*pi
        theta6(i) = theta6(i) - 2*pi;
    end

    %% Compute the coordinates
    Ax(i) = r2*cos(theta2(i));    % Coordinates of A
    Ay(i) = r2*sin(theta2(i));

    Bx(i) = r2*cos(theta2(i))+r3*cos(theta3); % Coordinates of B (moving pivot)
    By(i) = r2*sin(theta2(i))+r3*sin(theta3);

    Box(i) = r1*cos(theta1); % Coordinates of OB (fixed pivot)
    Boy(i) = r1*sin(theta1);

    Px1(i) = r2*cos(theta2(i))+(r3)*cos(theta3); % Coordinates of P1 (moving pivot)
    Py1(i) = r2*sin(theta2(i))+(r3)*sin(theta3);

    Cx(i) = r2*cos(theta2(i));    % Coordinates of C (crank)
    Cy(i) = r2*sin(theta2(i));

    % Px2(i) = r2*cos(theta2(i))+(r4)*cos(theta4); % Coordinates of P2 (coupler point)
    % Py2(i) = r2*sin(theta2(i))+(r4)*sin(theta4);

    if i <= 5
        fprintf('Theta3 for i=%d: %.4f\n', i, theta3);
        fprintf('Theta4 for i=%d: %.4f\n', i, theta4);
        fprintf('Coupler Point P%d: (%.4f, %.4f)\n', i, Px1(i), Py1(i));
        fprintf('-----------------------------\n');
    end
end

%% Plot the mechanism and coupler curve
for i = 1:length(theta2)
    % Plotting the mechanism components
    plot([0 Ax(i)], [0 Ay(i)], 'ro-', 'LineWidth', 5); hold on;     % r2
    plot([Ax(i) Bx(i)], [Ay(i) By(i)], 'go-', 'LineWidth', 5);      % r3
    plot([Bx(i) Box(i)], [By(i) Boy(i)], 'bo-', 'LineWidth', 5);    % r4
    plot([Box(i) 0], [Boy(i) 0], 'co-', 'LineWidth', 5);            % r1

    plot([Ax(i) Px1(i)], [Ay(i) Py1(i)], 'go-', 'LineWidth', 5);    % r5
    plot([Bx(i) Px1(i)], [By(i) Py1(i)], 'go-', 'LineWidth', 5);    % r6
    plot(Px1(1:i), Py1(1:i), '-b', 'LineWidth', 3);                  % Draw coupler curve
    % plot(Px2(1:i), Py2(1:i), '-r', 'LineWidth', 3)
    % plot(Px1, Py1, '-b', 'LineWidth', 3);
    % plot(Px2, Py2, '-r', 'LineWidth', 3);
    % Adding color to the crank motion (color gradient based on theta2)
    % color = [0, (i/length(theta2)), 1 - (i/length(theta2))];
    % plot([0 Cx(i)], [0 Cy(i)], 'o-', 'Color', color, 'LineWidth', 5); % Crank motion

    hold off
    grid on

    axis equal
    axis([-15 15 -15 15]);
    pbaspect([1 1 1])
    pause(0.001);
end
