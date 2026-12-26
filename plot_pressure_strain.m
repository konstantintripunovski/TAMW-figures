%% plot_pressure_strain.m  -  model pressure P and strain epsilon

% Parameters
EDP = 10; ESP = 100; Pmax = 120;   % pressures (mmHg)
e0  = 0.2;                          % peak strain
tau = linspace(0, 1, 1001);         % 0 = mitral valve closure, 1 = AVC

% Model curves
a = sqrt(Pmax - EDP);  b = sqrt(Pmax - ESP);
tauS = a/(a + b);                   % time of peak pressure
k    = (a + b)^2;
P    = Pmax - k*(tau - tauS).^2;    % pressure (mmHg)
eps_ = -e0*(3*tau.^2 - 2*tau.^3);   % strain

grey = [0.6 0.6 0.6];

%% Figure
figure('Color', 'w');
tiledlayout(2, 1, 'TileSpacing', 'compact');

% A: pressure
nexttile; hold on; box on;
xline(tauS, ':', 'Color', grey);
plot(tau, P, 'k-', 'LineWidth', 1.2);
plot([0 tauS 1], [EDP Pmax ESP], 'ko', 'MarkerFaceColor', 'k', 'Clipping', 'off');
text(0.03, EDP, '$P_{\mathrm{ED}}$', 'Interpreter', 'latex', 'HorizontalAlignment', 'left');
text(tauS, Pmax + 4, '$P_{\max}$', 'Interpreter', 'latex', ...
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom');
text(0.98, ESP - 4, '$P_{\mathrm{ES}}$', 'Interpreter', 'latex', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'top');
text(tauS + 0.02, 20, '$\tau^*$', 'Interpreter', 'latex', 'HorizontalAlignment', 'left');
ylabel('$P$ (mmHg)', 'Interpreter', 'latex');
title('\textbf{A}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 143]);
ylim([0 140]);  xticklabels({});

% B: strain
nexttile; hold on; box on;
yline(0, 'Color', grey);
xline(tauS, ':', 'Color', grey);
plot(tau, eps_, 'k-', 'LineWidth', 1.2);
plot(1, -e0, 'ko', 'MarkerFaceColor', 'k', 'Clipping', 'off');
text(0.98, -e0 - 0.01, '$-\varepsilon_0$', 'Interpreter', 'latex', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'top');
xlabel('normalised time $\tau$', 'Interpreter', 'latex');
ylabel('$\varepsilon$', 'Interpreter', 'latex');
title('\textbf{B}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 0.035]);
ylim([-0.25 0.03]);

set(findall(gcf, 'Type', 'axes'), 'XLim', [0 1], 'XTick', 0:0.2:1, 'TickLabelInterpreter', 'latex');
