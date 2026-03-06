% —— 参数 ——
w2 = 0.25;
w4 = 0.125;
beta_2 = [0, 10, 100];      % 三组 beta
beta_4 = [10, 10, 10];      % 三组 beta

% 角度（0~2π）
theta = linspace(0, 2*pi, 720);

shift_deg = 30;  % 偏移量
theta_shift = theta - deg2rad(shift_deg);

sin_sq = sin(theta_shift).^2;
sin_fq = sin(theta_shift).^4;

% 颜色
c1 = [38, 70, 83]   / 255;  % 深蓝绿色
c2 = [42, 157, 142] / 255;  % 青绿色
c3 = [233, 196, 107]/ 255;  % 浅黄色
cols = {c1, c2, c3};

% —— 极坐标作图（关键：显式用 polaraxes） ——
f = figure;
pax = polaraxes('Parent', f);
hold(pax, 'on');

r = 1./(1 + w2 * beta_2(1) * sin_sq + w4 * beta_4(1) * sin_fq);
polarplot(pax, theta, r, 'LineWidth', 2, 'Color', cols{1}, ...
    'DisplayName', sprintf('\\beta_2 = %g, \\beta_4 = %g', beta_2(1),beta_4(1)));

r = 1./(1 + w2 * beta_2(2) * sin_sq + w4 * beta_4(2) * sin_fq);
polarplot(pax, theta, r, 'LineWidth', 2, 'Color', cols{2}, ...
    'DisplayName', sprintf('\\beta_2 = %g, \\beta_4 = %g', beta_2(2),beta_4(2)));

r = 1./(1 + w2 * beta_2(3) * sin_sq + w4 * beta_4(3) * sin_fq);
polarplot(pax, theta, r, 'LineWidth', 2, 'Color', cols{3}, ...
    'DisplayName', sprintf('\\beta_2 = %g, \\beta_4 = %g', beta_2(3),beta_4(3)));


% 轴与标注
legend(pax, 'Location', 'bestoutside');
set(pax, 'ThetaZeroLocation', 'right', 'ThetaDir', 'counterclockwise'); % 0°在上、顺时针
thetaticks(0:30:330);
rticks('auto');
rticklabels(pax, {})  % 取消半径刻度标签
%title(pax, 'g(\psi) for different \beta');

hold(pax, 'off');

exportgraphics(f, 'polar_plot.png', 'Resolution', 300);