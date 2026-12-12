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
sVals = linspace(0, 2.5, 300);
[theta, s] = meshgrid(thetaVals, sVals);
EVals = E(theta, s);

swoopLevels = linspace(-0.6, -0.05, 6); %E < 0
loopLevels = linspace(0.3, 2.5, 6); %E > 0, top one peaks just under s = 2.5
borderLevel = [0 0]; %just E = 0

%exported at the size it appears in the report (include without widx    th=)
fig1 = figure('Name', 'Q3 Phase Portrait', 'Units', 'centimeters', 'Position', [2, 2, 12, 6.5]);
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
    'Color', cGreen, 'LineWidth', 2);

%steady glide
plot(0, 1, 'o', ...
    'Color', cBlack, 'MarkerFaceColor', cBlack, 'MarkerSize', 6);

xlabel('$\theta$', 'Interpreter', 'latex');
ylabel('$s = v/v_*$', 'Interpreter', 'latex');
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'$-\pi$', '$-\pi/2$', '$0$', '$\pi/2$', '$\pi$'});
xlim([-pi, pi]);
ylim([0, 2.5]);
yticks(0:0.5:2.5);
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 10);
ax = gca; ax.LooseInset = [0 0 0 0];

lgd = legend('Phugoid ($E < 0$)', 'Looping ($E > 0$)', 'Borderline ($E = 0$)', ...
    'Steady glide', 'Interpreter', 'latex', 'Location', 'southoutside', ...
    'Orientation', 'horizontal', 'NumColumns', 4);
lgd.Box = 'off';
lgd.ItemTokenSize = [10 6];
lgd.FontSize = 9;

grid on;
hold off;

exportgraphics(fig1, 'Q3_Phase_Portrait.pdf', 'ContentType', 'vector');

%% D > 0: DIVIDING CURVES
Ds = [0, 0.1, 0.2, 0.5];
colours = {cBlack, cBlue, cOrange, cGreen};

%half the text width each, so the two sit side by side at natural size
fig2 = figure('Name', 'Q3 Dividing Curves', 'Units', 'centimeters', 'Position', [2, 2, 7.6, 6]);
theme(fig2, 'light');
hold on;

for k = 1:length(Ds)
    [thetaCurve, sCurve] = dividingCurve(Ds(k));
    plot(thetaCurve, sCurve, ...
        'Color', colours{k}, 'LineWidth', 2);
end

%which side does what
text(0.45, 3.1, 'Looping', 'Interpreter', 'latex', 'FontSize', 10);
text(0.15, 0.7, 'Swooping', 'Interpreter', 'latex', 'FontSize', 10);

xlabel('$\theta$', 'Interpreter', 'latex');
ylabel('$s = v/v_*$', 'Interpreter', 'latex');
xlim([0, pi/2]);
xticks([0, pi/4, pi/2]);
xticklabels({'$0$', '$\pi/4$', '$\pi/2$'});
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 10);
ax = gca; ax.LooseInset = [0 0 0 0];
lgd2 = legend('$D = 0$', '$D = 0.1$', '$D = 0.2$', '$D = 0.5$', 'Interpreter', 'latex', 'Location', 'northeast');
lgd2.FontSize = 9;
lgd2.ItemTokenSize = [12 8];
grid on;
hold off;

exportgraphics(fig2, 'Q3_Dividing_Curves.pdf', 'ContentType', 'vector');

%% D > 0: MIN LOOPING SPEED
Dvals = linspace(0, 0.5, 26);
minSpeed = zeros(size(Dvals));

for k = 1:length(Dvals)
    [~, sCurve] = dividingCurve(Dvals(k));
    minSpeed(k) = sCurve(end); %s when theta = 0
end

fig3 = figure('Name', 'Q3 Looping Speed', 'Units', 'centimeters', 'Position', [2, 2, 7.6, 6]);
theme(fig3, 'light');
hold on;

plot(Dvals, minSpeed, ...
    'Color', cBlue, 'LineWidth', 1.5);

xlabel('$D$', 'Interpreter', 'latex');
ylabel('Min. speed to loop, $v_0/v_*$', 'Interpreter', 'latex');
xlim([0, 0.5]);
xticks(0:0.1:0.5);
ylim([1.5, 3.5]);
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 10);
ax = gca; ax.LooseInset = [0 0 0 0];
grid on;
hold off;

exportgraphics(fig3, 'Q3_Looping_Speed.pdf', 'ContentType', 'vector');

%% HELPERS
function [theta, s] = dividingCurve(D)
%start just above (pi/2, 0), run backwards until theta = 0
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
