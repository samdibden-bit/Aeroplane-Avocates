%% SETUP
%main ideas:
%1   E = s^3/3 - s cos(theta) is conserved when D = 0
%2   the borderline E = 0 splits swooping from looping
%3   minimum flat-throw speed to loop: sqrt(3) v*

%example numbers
mass = 0.005;
wingArea = 0.02;
liftCoeff = 1;
rho = 1.225;
g = 9.81;
vStar = sqrt(2*mass*g/(rho*wingArea*liftCoeff)); %cruise speed (v*)

E = @(theta,s) s.^3/3 - s.*cos(theta); %rebuilds E every time, will be helpful

%colourblind friendly colours
cBlack  = [0 0 0];
cBlue   = [0 114 178]/255;
cOrange = [213 94 0]/255;
cGreen  = [0 158 115]/255;

close all;

%% PLOTTING
[thetaGrid, sGrid] = meshgrid(linspace(-pi,pi,400), linspace(0,3,300));
EGrid = E(thetaGrid,sGrid); %E at every grid point

fig = figure('Name', 'Q3 Phase Portrait', 'Position', [100, 100, 700, 500]);
theme(fig, 'light');
hold on;

%which values of E get a line
phugoidLevels = linspace(-0.6, -0.05, 6); %6 lines between -2/3 and 0
loopingLevels = linspace(0.3, 6, 8);      %8 lines above 0
borderLevel   = [0 0];                    %[0 0] means "just E = 0"

%swooping (phugoid) (E<0)
contour(thetaGrid, sGrid, EGrid, phugoidLevels, ...
    'Color', cBlue, 'LineWidth', 1);

%looping flights (E > 0)
contour(thetaGrid, sGrid, EGrid, loopingLevels, ...
    'Color', cOrange, 'LineWidth', 1);

%borderline (E = 0), also draws the stall edge s = 0
contour(thetaGrid, sGrid, EGrid, borderLevel, ...
    'Color', cGreen, 'LineWidth', 2.5);

%steady glide, the minimum of E
plot(0, 1, 'o', ...
    'Color', cBlack, 'MarkerFaceColor', cBlack, 'MarkerSize', 7);

%saddles, straight up/down at zero speed (where the borderline ends)
plot([-pi/2, pi/2], [0, 0], 'o', ...
    'Color', cBlack, 'MarkerFaceColor', 'w', 'MarkerSize', 7, 'LineWidth', 1.5);

%axis labels
xlabel('$\theta$', 'Interpreter', 'latex');
ylabel('$s = v/v^*$', 'Interpreter', 'latex');

%x ticks at multiples of pi/2 (use latex for pi symbols)
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'$-\pi$', '$-\pi/2$', '$0$', '$\pi/2$', '$\pi$'});

%keep tick label font and size nice and consistent
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 12);

legend( ...
    'Phugoid ($-\frac{2}{3} < E < 0$)', ...
    'Looping ($E > 0$)', ...
    'Borderline ($E = 0$)', ...
    'Steady glide ($E = -\frac{2}{3}$)', ...
    'Saddles ($E = 0$)', ...
    'Interpreter', 'latex', 'Location', 'northwest');

grid on;
hold off;

exportgraphics(fig, 'Q3_Phase_Portrait.pdf');
