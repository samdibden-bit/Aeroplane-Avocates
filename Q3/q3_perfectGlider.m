%% SETUP
%main ideas:
%1 E = s^3/3 - s cos(theta) is conserved when D = 0
%2 the borderline E = 0 splits swooping from looping
%3 minimum flat-throw speed to loop is sqrt(3) v*

%example numbers
m = 0.005;
S = 0.02;
CL = 1;
rho = 1.225;
g = 9.81;
vStar = sqrt(2*m*g/(rho*S*CL)); %cruise speed

E = @(theta,s) s.^3/3 - s.*cos(theta); %conserved when D = 0

%colourblind friendly colours
cBlack = [0 0 0];
cBlue = [0 114 178]/255;
cOrange = [213 94 0]/255;
cGreen = [0 158 115]/255;

close all;

%% D = 0: PHASE PORTRAIT
thetaVals = linspace(-pi, pi, 400);
sVals = linspace(0, 3, 300);
[theta, s] = meshgrid(thetaVals, sVals);
EVals = E(theta, s);

swoopLevels = linspace(-0.6, -0.05, 6); %E < 0
loopLevels = linspace(0.3, 6, 8); %E > 0
borderLevel = [0 0]; %just E = 0

fig1 = figure('Name', 'Q3 Phase Portrait', 'Position', [100, 100, 560, 440]);
theme(fig1, 'light');
hold on;

%swooping
contour(theta, s, EVals, swoopLevels, ...
    'Color', cBlue, 'LineWidth', 1);

%looping
contour(theta, s, EVals, loopLevels, ...
    'Color', cOrange, 'LineWidth', 1);

%borderline, also draws s = 0
contour(theta, s, EVals, borderLevel, ...
    'Color', cGreen, 'LineWidth', 2.5);

%steady glide
plot(0, 1, 'o', ...
    'Color', cBlack, 'MarkerFaceColor', cBlack, 'MarkerSize', 7);

%saddles
plot([-pi/2, pi/2], [0, 0], 'o', ...
    'Color', cBlack, 'MarkerFaceColor', 'w', 'MarkerSize', 7, 'LineWidth', 1.5);

xlabel('$\theta$', 'Interpreter', 'latex');
ylabel('$s = v/v_*$', 'Interpreter', 'latex');
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'$-\pi$', '$-\pi/2$', '$0$', '$\pi/2$', '$\pi$'});
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 14);
legend('Phugoid ($E < 0$)', 'Looping ($E > 0$)', 'Borderline ($E = 0$)', ...
    'Steady glide', 'Saddles', 'Interpreter', 'latex', 'Location', 'southoutside', 'NumColumns', 3);
grid on;
hold off;

exportgraphics(fig1, 'Q3_Phase_Portrait.pdf');

%% D > 0: DIVIDING CURVES
Ds = [0, 0.1, 0.2, 0.5];
colours = {cBlack, cBlue, cOrange, cGreen};

fig2 = figure('Name', 'Q3 Dividing Curves', 'Position', [100, 100, 450, 360]);
theme(fig2, 'light');
hold on;

for k = 1:length(Ds)
    [thetaCurve, sCurve] = dividingCurve(Ds(k));
    plot(thetaCurve, sCurve, ...
        'Color', colours{k}, 'LineWidth', 2);
end

%saddle
plot(pi/2, 0, 'o', ...
    'Color', cBlack, 'MarkerFaceColor', 'w', 'MarkerSize', 7, 'LineWidth', 1.5);

xlabel('$\theta$', 'Interpreter', 'latex');
ylabel('$s = v/v_*$', 'Interpreter', 'latex');
xlim([0, pi/2]);
xticks([0, pi/4, pi/2]);
xticklabels({'$0$', '$\pi/4$', '$\pi/2$'});
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 14);
legend('$D = 0$', '$D = 0.1$', '$D = 0.2$', '$D = 0.5$', 'Saddle', 'Interpreter', 'latex', 'Location', 'northeast');
grid on;
hold off;

exportgraphics(fig2, 'Q3_Dividing_Curves.pdf');

%% D > 0: MIN LOOPING SPEED
Dvals = linspace(0, 0.5, 26);
minSpeed = zeros(size(Dvals));

for k = 1:length(Dvals)
    [~, sCurve] = dividingCurve(Dvals(k));
    minSpeed(k) = sCurve(end); %s when theta = 0
end

fig3 = figure('Name', 'Q3 Looping Speed', 'Position', [100, 100, 450, 360]);
theme(fig3, 'light');
hold on;

plot(Dvals, minSpeed, ...
    'Color', cBlue, 'LineWidth', 1.5);

%exact at D = 0
plot(0, sqrt(3), 'o', ...
    'Color', cOrange, 'MarkerFaceColor', cOrange, 'MarkerSize', 7);

xlabel('$D$', 'Interpreter', 'latex');
ylabel('Min. speed to loop, $v_0/v_*$', 'Interpreter', 'latex');
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 14);
legend('Numerical', '$\sqrt{3}$ (exact, $D = 0$)', 'Interpreter', 'latex', 'Location', 'northwest');
grid on;
hold off;

exportgraphics(fig3, 'Q3_Looping_Speed.pdf');

%% HELPERS
function [theta, s] = dividingCurve(D)
%start just above the saddle, run backwards until theta = 0
opts = odeset('RelTol', 1e-10, 'AbsTol', 1e-12, 'Events', @stopWhenLevel);
y0 = [pi/2; 1e-5];
tspan = [0, -60]; %negative = backwards
f = @(tau, y) gliderOde(tau, y, D);
[~, y] = ode45(f, tspan, y0, opts);
theta = y(:,1);
s = y(:,2);
end

function dy = gliderOde(~, y, D)
%tau-time version (dt = s dtau)
theta = y(1);
s = y(2);
dTheta = s^2 - cos(theta);
dS = -s*sin(theta) - D*s^3;
dy = [dTheta; dS];
end

function [value, isterminal, direction] = stopWhenLevel(~, y)
value = y(1); %theta
isterminal = 1; %stop
direction = 0; %either way
end
