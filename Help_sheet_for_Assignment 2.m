%%MSD Course - Simulating Fourbar Mechanism with coupler curves. 
%%Help sheet
clear all;
clc

%%link lengths
r1=;r2=;r3=;r4=;

%%input angles
theta2 = 0:0.01:2*pi;
theta1 = 0;


Ax=zeros(length(theta2));
Ay=zeros(length(theta2));

for i=1:length(theta2)

%%write the mathematical equations here    
theta3=??
theta4=??


%%Compute the coordinates and simulate the motion here

Ax(i) = r2*cos(theta2(i));   %coordinates of A
Ay(i) = r2*sin(theta2(i));

Bx(i) = r2*cos(theta2(i))+r3*cos(theta3(i)); %coordinates of B (moving pivot)
By(i) = r2*sin(theta2(i))+r3*sin(theta3(i));

Box(i) = r1*cos(theta1); %coordinates of OB (fixed pivot)
Boy(i) = r1*sin(theta1);

Px1(i) = r2*cos(theta2(i))+(r3)*cos(theta3(i)); %coordinates of P (moving pivot) - A trivial coupler curve. 
Py1(i) = r2*sin(theta2(i))+(r3)*sin(theta3(i));

plot([0 Ax(i)], [0 Ay(i)],'ro-','LineWidth',5);hold on;     %r2
plot([Ax(i) Bx(i)], [Ay(i) By(i)], 'go-','LineWidth',5);    %r3
plot([Bx(i) Box(i)], [By(i) Boy(i)], 'bo-','LineWidth',5);  %r4
plot([Box(i) 0], [Boy(i) 0], 'co-','LineWidth',5);          %r1


plot([Ax(i) Px1(i)], [Ay(i) Py1(i)], 'go-','LineWidth',5);  %r5
plot([Bx(i) Px1(i)], [By(i) Py1(i)], 'go-','LineWidth',5);  %r6
plot(Px1,Py1, '-','LineWidth',2);                             %Draw coupler curve               


hold off
grid on

axis([-15 15 -15 15]);
%axis equal
pbaspect([1 1 1])
pause(0.001);
end