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

%exported at the size it appears in the report (include without width=)
fig1 = figure('Name', 'Q2 Equilibria', 'Units', 'centimeters', 'Position', [2, 2, 12, 4.5]);
theme(fig1, 'light');
hold on;

plot(thetaEq, sEq, ...
    'Color', cBlue, 'LineWidth', 1.5);
plot(thetaMarks, sMarks, 'o', ...
    'Color', cOrange, 'MarkerFaceColor', cOrange, 'MarkerSize', 4);

%label each marker with its D
%D = 0, 1, 2 below-right of the point; D = 3, 4 to the left so they don't overlap
for k = 1:length(Dmarks)
    if Dmarks(k) <= 2
        text(thetaMarks(k) + 0.04, sMarks(k) - 0.05, sprintf('$D = %d$', Dmarks(k)), ...
            'Interpreter', 'latex', 'FontSize', 10);
    else
        text(thetaMarks(k) - 0.04, sMarks(k), sprintf('$D = %d$', Dmarks(k)), ...
            'Interpreter', 'latex', 'FontSize', 10, 'HorizontalAlignment', 'right');
    end
end

xlabel('$\theta^*$', 'Interpreter', 'latex');
ylabel('$s^*$', 'Interpreter', 'latex', 'Rotation', 0, ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'middle');
xlim([-1.75, 0.3]);
ylim([0.4, 1.05]);
xticks([-pi/2, -pi/4, 0]);
xticklabels({'$-\pi/2$', '$-\pi/4$', '$0$'});
yticks(0.4:0.2:1);
set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 10);
ax = gca; ax.LooseInset = [0 0 0 0];
grid on;
hold off;

exportgraphics(fig1, 'Q2_Equilibria.pdf', 'ContentType', 'vector');
