%% plot_perturbation.m  -  optimal strain perturbation and smooth approximations

% Parameters
EDP = 10; ESP = 100; Pmax = 120;   % pressures (mmHg)
e0 = 0.2;  eta0 = 0.2;              % peak strain, perturbation amplitude
kappas = [0.5 0.2 0.05];            % smoothing widths (panel A)
kB = 0.5;  rs = [0.125 0.25];        % smoothing width and scalings (panel B)
tau = linspace(0, 1, 2001);         % 0 = mitral valve closure, 1 = AVC

% Curves
tauS = sqrt(Pmax - EDP)/(sqrt(Pmax - EDP) + sqrt(Pmax - ESP));
eps_ = -e0*(3*tau.^2 - 2*tau.^3);                       % baseline strain
phi0 = @(k) tanh(tau/k) .* tanh((tau - tauS)/k);        % smooth perturbation
phiK = @(k) phi0(k) / max(abs(phi0(k)));                % rescaled to max |phi| = 1

% Colours (Okabe-Ito blue in three shades, plus orange)
blues = [0.65 0.82 0.93; 0.30 0.60 0.82; 0 0.447 0.698];
blue = [0 0.447 0.698];  orange = [0.835 0.369 0];  grey = [0.6 0.6 0.6];

%% Figure
figure('Color', 'w');
tiledlayout(2, 1, 'TileSpacing', 'compact');

% A: optimal perturbation and smooth approximations
nexttile; hold on; box on;
yline(0, 'Color', grey);
xline(tauS, ':', 'Color', grey);
plot(tau, sign(tau - tauS), 'k--', 'LineWidth', 1.2);
for i = 1:3, plot(tau, phiK(kappas(i)), '-', 'Color', blues(i,:), 'LineWidth', 1.2); end
text(tauS - 0.02, 0.5, '$\tau^*$', 'Interpreter', 'latex', 'HorizontalAlignment', 'right');
legend('', '', '$\mathrm{sign}(\omega)$', '$\kappa = 0.5$', '$\kappa = 0.2$', '$\kappa = 0.05$', ...
    'Interpreter', 'latex', 'Box', 'off', 'Location', 'northwest');
ylabel('$\varphi$', 'Interpreter', 'latex');
title('\textbf{A}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 1.2]);
ylim([-1.15 1.15]);  xticklabels({});

% B: baseline and perturbed strain
nexttile; hold on; box on;
xline(tauS, ':', 'Color', grey);
plot(tau, eps_, 'k-', 'LineWidth', 1.2);
plot(tau, eps_ + rs(1)*eta0*phiK(kB), '--', 'Color', blue,   'LineWidth', 1.2);
plot(tau, eps_ + rs(2)*eta0*phiK(kB), '--', 'Color', orange, 'LineWidth', 1.2);
plot(tau, eps_ + 0.5*eta0*phiK(0.1), '-.', 'Color', [0.45 0.45 0.45], 'LineWidth', 1.2);
legend('', 'baseline', '$r = 0.125$', '$r = 0.25$', '$r = 0.5$, $\kappa = 0.1$', ...
    'Interpreter', 'latex', 'Box', 'off', 'Location', 'southwest');
xlabel('$\tau$', 'Interpreter', 'latex');
ylabel('strain', 'Interpreter', 'latex');
title('\textbf{B}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 0.055]);
ylim([-0.3 0.05]);

set(findall(gcf, 'Type', 'axes'), 'XLim', [0 1], 'XTick', 0:0.2:1, 'TickLabelInterpreter', 'latex');
