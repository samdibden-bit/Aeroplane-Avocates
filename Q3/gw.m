D = 1;
y0 = [0; 1.5];                 % [initial angle theta0; initial speed s0]
tauEnd = 1;

% Rescaled equations: y(1) = theta, y(2) = s
f = @(tau, y) [y(2)^2 - cos(y(1));
    -y(2)*sin(y(1)) - D*y(2)^3];

% Reference state at tau = 1
options = odeset('RelTol', 1e-12, 'AbsTol', 1e-14);
[~, yRef] = ode45(f, [0, tauEnd], y0, options);
referenceState = yRef(end, :).';

% Fixed-step RK4 with successively halved steps in tau
numSteps = [10; 20; 40; 80];
deltaTau = tauEnd ./ numSteps;
finalError = zeros(size(deltaTau));

for j = 1:numel(numSteps)
    h = deltaTau(j);
    y = y0;

    for n = 1:numSteps(j)
        tau = (n - 1)*h;

        k1 = f(tau, y);
        k2 = f(tau + h/2, y + h*k1/2);
        k3 = f(tau + h/2, y + h*k2/2);
        k4 = f(tau + h, y + h*k3);

        y = y + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
    end

    finalError(j) = norm(y - referenceState, inf);
end

% Each order compares the current error with the preceding error
observedOrder = NaN(size(deltaTau));
observedOrder(2:end) = log2(finalError(1:end-1) ./ finalError(2:end));

disp(table(numSteps, deltaTau, finalError, observedOrder, ...
    'VariableNames', {'Steps', 'DeltaTau', 'FinalError', 'ObservedOrder'}));