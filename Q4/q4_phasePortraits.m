
D_values = [0, 1, 3];

%colourblind friendly colours
cBlue = [0 114 178]/255;
cOrange = [213 94 0]/255;

close all;

for k = 1:3

    D = D_values(k);

    % Calculate equilibrium

    theta_star = -atan(D);
    s_star = (1+D^2)^(-1/4);

    % Define the differential equations

    f = @(t,y) [(y(2)^2-cos(y(1)))/y(2);
        -sin(y(1))-D*y(2)^2];

    %exported at the size it appears in the report
    fig = figure('Name', sprintf('Q4 D = %d', D), 'Units', 'centimeters', 'Position', [2, 2, 5.2, 5.4]);
    theme(fig, 'light');
    hold on

    % Create grid around equilibrium
    theta = linspace(theta_star-0.4,theta_star+0.4,13);
    s = linspace(s_star-0.4,s_star+0.4,13);
    [TH,S] = meshgrid(theta,s);

    % Calculate direction at each point
    dtheta = (S.^2-cos(TH))./S;
    ds = -sin(TH)-D*S.^2;

    % Normalise arrows
    magnitude = sqrt(dtheta.^2+ds.^2);
    magnitude(magnitude < 1e-8) = Inf;

    quiver(TH,S,dtheta./magnitude,ds./magnitude,0.5, ...
        'Color',[0.7 0.7 0.7])

    % Choose initial conditions around equilibrium
    angles = linspace(0,2*pi,9);

    for j = 1:8

        theta0 = theta_star + 0.35*cos(angles(j));
        s0 = s_star + 0.35*sin(angles(j));

        if D == 0
            theta0 = theta_star;
            s0 = s_star + 0.03*j;
        end

        % Solve differential equations
        [t,y] = ode45(f,[0 20],[theta0;s0], ...
            odeset('RelTol',1e-9,'AbsTol',1e-11));

        % Plot trajectory
        plot(y(:,1),y(:,2), ...
            'Color', cBlue, 'LineWidth', 1);

    end

    % Mark equilibrium
    plot(theta_star,s_star,'o', ...
        'Color', cOrange, 'MarkerFaceColor', cOrange, 'MarkerSize', 4);


    xlabel('$\theta$', 'Interpreter', 'latex');
    ylabel('$s$', 'Interpreter', 'latex');


    title(sprintf('$D = %d$',D), 'Interpreter', 'latex');

    axis equal;
    xlim([theta_star-0.4 theta_star+0.4])
    ylim([s_star-0.4 s_star+0.4])

    set(gca, 'TickLabelInterpreter', 'latex', 'FontSize', 9);

    set(gca, 'Units', 'centimeters', 'Position', [1.15, 1, 3.8, 3.8]);

    grid on
    hold off

    exportgraphics(fig, sprintf('Q4%d.pdf', D), 'ContentType', 'vector', 'Padding', 'figure');

end
