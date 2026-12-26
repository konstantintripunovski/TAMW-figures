%% plot_perturbation_L2.m  -  L2-optimal strain perturbation vs max-norm optimum

% Parameters
EDP = 10; ESP = 100; Pmax = 120;   % pressures (mmHg)
e0 = 0.2;  eta0 = 0.2;              % peak strain, perturbation amplitude
rs = [0.05 0.1];                    % perturbation scalings (panel B)
tau = linspace(0, 1, 2001);         % 0 = mitral valve closure, 1 = AVC

% Curves
a = sqrt(Pmax - EDP);  b = sqrt(Pmax - ESP);
tauS = a/(a + b);                   % time of peak pressure
k    = (a + b)^2;
Pdot = -2*k*(tau - tauS);           % analytic dP/dtau
eps_ = -e0*(3*tau.^2 - 2*tau.^3);   % baseline strain
om   = Pdot .* eps_ .* (2 + eps_);  % omega
phiS = om / sqrt(trapz(tau, om.^2));% L2-optimal perturbation

% Colours (Okabe-Ito, colour-blind safe)
blue = [0 0.447 0.698];  orange = [0.835 0.369 0];  grey = [0.6 0.6 0.6];

%% Figure
figure('Color', 'w');
tiledlayout(2, 1, 'TileSpacing', 'compact');

% A: L2-optimal and max-norm-optimal perturbations
nexttile; hold on; box on;
yline(0, 'Color', grey);
xline(tauS, ':', 'Color', grey);
plot(tau, phiS, '-', 'Color', blue, 'LineWidth', 1.2);
plot(tau(2:end), sign(om(2:end)), 'k--', 'LineWidth', 1.2);   % skip tau = 0, where omega = 0
text(tauS - 0.02, 1.5, '$\tau^*$', 'Interpreter', 'latex', 'HorizontalAlignment', 'right');
legend('', '', '$\int\varphi^2 = 1$', '$|\varphi| \le 1$', ...
    'Interpreter', 'latex', 'Box', 'off', 'Location', 'northwest');
ylabel('$\varphi$', 'Interpreter', 'latex');
title('\textbf{A}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 3.1]);
ylim([-1.3 3]);  xticklabels({});

% B: baseline and perturbed strain
nexttile; hold on; box on;
xline(tauS, ':', 'Color', grey);
plot(tau, eps_, 'k-', 'LineWidth', 1.2);
plot(tau, eps_ + rs(1)*eta0*phiS, '--', 'Color', blue,   'LineWidth', 1.2);
plot(tau, eps_ + rs(2)*eta0*phiS, '--', 'Color', orange, 'LineWidth', 1.2);
plot(tau, eps_ + 0.25*eta0*phiS, '-.', 'Color', [0.45 0.45 0.45], 'LineWidth', 1.2);
legend('', 'baseline', '$r = 0.05$', '$r = 0.1$', '$r = 0.25$', ...
    'Interpreter', 'latex', 'Box', 'off', 'Location', 'southwest');
xlabel('$\tau$', 'Interpreter', 'latex');
ylabel('strain', 'Interpreter', 'latex');
title('\textbf{B}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 0.055]);
ylim([-0.25 0.05]);

set(findall(gcf, 'Type', 'axes'), 'XLim', [0 1], 'XTick', 0:0.2:1, 'TickLabelInterpreter', 'latex');
