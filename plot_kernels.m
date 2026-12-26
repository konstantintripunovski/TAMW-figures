%% plot_kernels.m  -  work kernels K_M, K_T and their difference w

% Parameters
EDP = 10; ESP = 100; Pmax = 120;   % pressures (mmHg)
e0  = 0.2;                          % peak strain
tau = linspace(0, 1, 1001);         % 0 = mitral valve closure, 1 = AVC

% Model curves
a = sqrt(Pmax - EDP);  b = sqrt(Pmax - ESP);
tauS = a/(a + b);                   % time of peak pressure
k    = (a + b)^2;
eps_ = @(t) -e0*(3*t.^2 - 2*t.^3);  % strain

% Kernels (analytic derivative of P)
Pdot = @(t) -2*k*(t - tauS);
KM = Pdot(tau);
KT = (1 + eps_(tau)).^2 .* Pdot(tau);
wf = @(t) Pdot(t) .* ((1 + eps_(t)).^2 - 1);
w  = wf(tau);

% Minimum of w on [0, tau*] and value at AVC
[tauMin, wMin] = fminbnd(wf, 0, tauS);
w1 = wf(1);
fprintf('tau* = %.3f, k = %.1f\n', tauS, k);
fprintf('min w = %.1f at tau = %.3f, w(1) = %.1f\n', wMin, tauMin, w1);

% Colours (Okabe-Ito, colour-blind safe)
blue = [0 0.447 0.698];  orange = [0.835 0.369 0];  grey = [0.6 0.6 0.6];

%% Figure
figure('Color', 'w');
tiledlayout(2, 1, 'TileSpacing', 'compact');

% A: K_M and K_T
nexttile; hold on; box on;
yline(0, 'Color', grey);
xline(tauS, ':', 'Color', grey);
plot(tau, KM, '-',  'Color', blue,   'LineWidth', 1.2);
plot(tau, KT, '--', 'Color', orange, 'LineWidth', 1.2);
text(tauS + 0.02, 150, '$\tau^*$', 'Interpreter', 'latex', 'HorizontalAlignment', 'left');
legend('', '', '$\mathcal{K}_M$', '$\mathcal{K}_T$', 'Interpreter', 'latex', 'Box', 'off');
ylabel('$\mathcal{K}$ (mmHg)', 'Interpreter', 'latex');
title('\textbf{A}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 360]);
ylim([-170 350]);  xticklabels({});

% B: w
nexttile; hold on; box on;
yline(0, 'Color', grey);
xline(tauS, ':', 'Color', grey);
plot(tau, w, 'k-', 'LineWidth', 1.2);
plot(tauMin, wMin, 'ko', 'MarkerFaceColor', 'k');
plot(1, w1, 'ks', 'MarkerFaceColor', 'k');
text(tauMin, wMin - 4, sprintf('$\\tau = %.3f$', tauMin), 'Interpreter', 'latex', ...
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'top');
text(0.98, w1 + 4, 'AVC', 'Interpreter', 'latex', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'bottom');
xlabel('normalised time $\tau$', 'Interpreter', 'latex');
ylabel('$\mathcal{K}_T - \mathcal{K}_M$ (mmHg)', 'Interpreter', 'latex');
title('\textbf{B}', 'Interpreter', 'latex', 'HorizontalAlignment', 'left', 'Position', [0 65]);
ylim([-35 60]);

set(findall(gcf, 'Type', 'axes'), 'XLim', [0 1], 'XTick', 0:0.2:1, 'TickLabelInterpreter', 'latex');
