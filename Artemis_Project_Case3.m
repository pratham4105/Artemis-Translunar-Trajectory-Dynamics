% initial Data
RE = 6371e3
RM = 1737e3
dEM = 384400e3 %distance from center of earth to center of moon
g0E = 9.807 % m/s^2
g0M = 1.62 %m/s^2
muE = g0E*RE^2
TM = 2*pi*sqrt(dEM^3/muE) %seconds
TMdays = TM/60/60/24 % period in days
omM = 2*pi/TM % rad/s, angular speed of earth-moon rotating frame
muM = g0M*RM^2

% TLI orbit data
hp = 185e3 % m, perigee altitude (from surface of earth)
dam = 6500e3 % distance from moon surface to apogee
rp = RE + hp % perigee from center of earth
ra = dEM + RM + dam % apogee from center of the earth
a = (rp+ra)/2 % semi-major axis 
c = a - rp % location of foci
b = sqrt(a^2 - c^2) % semi-minor axis
vp = sqrt(muE*(2/rp-1/a)) % m/s, initial speed at perigee, vis-visa
va = sqrt(muE*(2/ra-1/a)) % m/s, speed at apogee, vis-visa
T = 2*pi*sqrt(a^3/muE) % s, orbital period of artemis
Thrs = T/60/60 % period of artemis in hours

thetaM_0 = omM * (T/2) % radians, initial moon angle from horizon at t = 0

%initial position and inertial velocity
x10 = -rp*cos(thetaM_0)
x20 = -rp*sin(thetaM_0)
vI1 = vp*sin(thetaM_0)
vI2 = -vp*cos(thetaM_0)

%velocity in rotating frame
v10 = vI1 + omM*x20
v20 = vI2 - omM*x10

% initial condition vector
init3 = [x10;x20;v10;v20] % [x;y;vx;vy]

%simulation time
time = [0 T]

%solving ODE
options = odeset('RelTol',1e-9);
[t,y] = ode45(@(t,y) rotatingEOM(t,y,muE,muM,omM,dEM), time, init3, options)

% extracting and calculating values
x1 = y(:,1);
x2 = y(:,2)
v1 = y(:,3)
v2 = y(:,4)

xMoon = dEM
yMoon = 0
dAM = sqrt((x1-xMoon).^2 + (x2-yMoon).^2) % distance between artemis and moon

% figure 1 : artemis orbit
figure
plot(x1/1000, x2/1000,'r','LineWidth',1.5)
hold on
theta = linspace(0,2*pi,200)
xEarth = RE*cos(theta)
yEarth = RE*sin(theta)
plot(xEarth/1000, yEarth/1000,'b', 'LineWidth', 1.5)
plot(dEM/1000, 0, 'ko', 'Linewidth', 1.5)
axis equal
grid on
xlabel('x (km)')
ylabel('y (km)')
title('Artemis TLI orbit - Rotating frame')
legend('Artemis', 'Earth','Moon', 'Location', 'best')

% artemis moon distance figure
figure
plot(t/3600, dAM/1000, 'LineWidth', 1.5)
grid on
xlabel('Time (hours)')
ylabel('distance from artemis to moon (km)')
title('distance between artemis and moon')
legend('Artemis distance from the moon')

[minDist,index] = min(dAM);

minDist/1000
x1(index)/1000
x2(index)/1000
t(index)/3600

% Equations of motion
function dydt = rotatingEOM(t,y,muE,muM,omM,dEM)
    x1 = y(1)
    x2 = y(2)
    v1 = y(3)
    v2 = y(4)

    r = sqrt(x1^2+x2^2)
    rM = sqrt((x1-dEM)^2 + x2^2)

    %rotating frame acceleration
    a1 = (-muE*x1)/r^3 + 2*omM*v2 + (omM^2)*x1 - (muM*(x1-dEM))/rM^3
    a2 = (-muE*x2)/r^3 - 2*omM*v1 + (omM^2)*x2 - (muM*(x2))/rM^3

    dydt = [v1;v2;a1;a2]

end