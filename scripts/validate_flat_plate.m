clear; clc; close all;

%% 1. Load Fluent .xy Data (Automatically skipping header/footer lines)
c1_cf = load_fluent_xy('case1_cf_rex.xy');
c2_cf = load_fluent_xy('case2_cf_rex.xy');
c2_bl = load_fluent_xy('case2_uplus_yplus.xy');

% Filter and sort ascending by column 1 (Re_x or y+) to eliminate partition jump lines
c1_cf = sortrows(c1_cf(c1_cf(:,1) > 2e3, :), 1);
c2_cf = sortrows(c2_cf(c2_cf(:,1) > 2e3, :), 1);
c2_bl = sortrows(c2_bl(c2_bl(:,1) > 0, :), 1);

%% 2. Analytical Correlations (from NASA / CFD Support Benchmark)
rex_vec = logspace(3.3, 6.85, 500);
cf_laminar   = 0.664 ./ sqrt(rex_vec);                 % Blasius laminar solution
cf_turbulent = 0.445 ./ (log(0.06 .* rex_vec)).^2;     % Frank White turbulent correlation

yp_sub = logspace(-1.5, 1.15, 200);                    % Viscous sublayer: u+ = y+
yp_log = logspace(0.7, 4.1, 300);                      % Log-law: u+ = ln(y+)/0.41 + 5
up_log = (1 / 0.41) .* log(yp_log) + 5.0;

%% 3. Figure 1: Friction Coefficient (Cf vs. Re_x)
fig1 = figure('Color', 'w', 'Position', [100, 100, 850, 520]);
semilogx(rex_vec, cf_laminar, 'g-', 'LineWidth', 1.8); hold on;
semilogx(rex_vec, cf_turbulent, 'Color', [0.92, 0.50, 0.05], 'LineWidth', 1.8);
semilogx(c2_cf(:,1), c2_cf(:,2), 'b-s', 'MarkerSize', 3.5, 'LineWidth', 1.2);
semilogx(c1_cf(:,1), c1_cf(:,2), 'r-s', 'MarkerSize', 4.0, 'LineWidth', 1.2);

grid on;
xlim([2e3, 1e7]);
ylim([0, 0.02]);
xlabel('Re_x', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('C_f', 'FontSize', 12, 'FontWeight', 'bold');
title('Friction Coefficient vs. Reynolds Number (ANSYS Fluent Validation)', 'FontSize', 13);
legend('Analytical Laminar (Blasius)', ...
    'Analytical Turbulent (White)', ...
    'ANSYS Fluent, Transition SST (200\times400)', ...
    'ANSYS Fluent, k-\omega SST (200\times50)', ...
    'Location', 'northeast', 'FontSize', 10);

exportgraphics(fig1, 'Cf_vs_Rex_Validation.png', 'Resolution', 300);

%% 4. Figure 2: Dimensionless Boundary Layer Profile (u+ vs. y+ at Re_theta = 10,000)
fig2 = figure('Color', 'w', 'Position', [150, 150, 850, 520]);
semilogx(yp_sub, yp_sub, 'k--', 'LineWidth', 1.4); hold on;
semilogx(yp_log, up_log, 'k-', 'LineWidth', 1.4);
semilogx(c2_bl(:,1), c2_bl(:,2), 'b-s', 'MarkerSize', 3.5, 'LineWidth', 1.3);

grid on;
xlim([0.03, 1.5e4]);
ylim([0, 35]);
xlabel('y^+', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('u^+', 'FontSize', 12, 'FontWeight', 'bold');
title('Developed Boundary Layer: u^+ vs. y^+ at Re_\theta \approx 10,000', 'FontSize', 13);
legend('Viscous Sublayer (u^+ = y^+)', ...
    'Law of the Wall (u^+ = ln(y^+)/0.41 + 5)', ...
    'ANSYS Fluent, Transition SST (200\times400)', ...
    'Location', 'northwest', 'FontSize', 10);

exportgraphics(fig2, 'uplus_vs_yplus_Validation.png', 'Resolution', 300);

%% Helper Function: Parse Fluent .xy File Cleanly
function data = load_fluent_xy(filename)
lines = readlines(filename);
data = [];
for k = 1:length(lines)
    vals = sscanf(lines(k), '%f %f');
    if numel(vals) == 2
        data(end+1, :) = vals'; %#ok<AGROW>
    end
end
end