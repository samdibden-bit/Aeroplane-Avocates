%% SETUP
%equilibrium of the glider for 0 <= D <= 4 (Task 2)
%theta' = 0 and s' = 0 give tan(theta) = -D and s = (1 + D^2)^(-1/4)
%so as D changes the equilibrium moves along s^2 = cos(theta)

%colourblind friendly colours
cOrange = [213 94 0]/255;
cBlue = [0 114 178]/255;

close all;

%% EQUILIBRIUM AS D CHANGES
Dvals = linspace(0, 4, 200);
thetaEq = -atan(Dvals);
sEq = (1 + Dvals.^2).^(-1/4);

Dmarks = 0:4;
thetaMarks = -atan(Dmarks);
sMarks = (1 + Dmarks.^2).^(-1/4);

fig1 = figure('Name', 'Q2 Equilibria', 'Position', [100, 100, 450, 360]);
theme(fig1, 'light');
hold on;

plot(thetaEq, sEq, ...
    'Color', cBlue, 'LineWidth', 1.5);
plot(thetaMarks, sMarks, 'o', ...
    'Color', cOrange, 'MarkerFaceColor', cOrange, 'MarkerSize', 5);

%label each marker with its D
for k = 1:length(Dmarks)
    text(thetaMarks(k) + 0.05, sMarks(k) - 0.04, sprintf('$D = %d$', Dmarks(k)), ...
        'Interpreter', 'latex', 'FontSize', 12);
end

xlabel('$\theta^*$', 'Interpreter', 'latex');
ylabel('$s^*$', 'Interpreter', 'latex');
xlim([-pi/2, 0.3]);
ylim([0, 1.15]);
xticks([-pi/2, -pi/4, 0]);
xticklabels({'$-\pi/2$', '$-\pi/4$', '$0$'});
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 14);
grid on;
hold off;

exportgraphics(fig1, 'Q2_Equilibria.pdf');
