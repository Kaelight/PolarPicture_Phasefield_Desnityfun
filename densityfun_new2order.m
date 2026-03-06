% —— 参数 ——
w2 = 0.25;
beta = 30;                % 固定 beta=30

wf_list = [1, 0.5, 0.25, 0];
wm_list = [0, 0.5, 0.75, 1];

% 角度（0~2π）
theta = linspace(0, 2*pi, 720);

% 颜色（4条线）
c1 = [38, 70, 83]   / 255;  % 深蓝绿色
c2 = [42, 157, 142] / 255;  % 青绿色
c3 = [233, 196, 107]/ 255;  % 浅黄色
c4 = [244, 162, 97] / 255;  % 橙色（新增）
cols = {c1, c2, c3, c4};

% 线类型
% l_style

I = 1;   % 你的原代码里 I(k)=1，这里统一为1即可

% —— 极坐标作图（显式用 polaraxes） ——
f = figure;
pax = polaraxes('Parent', f);
hold(pax, 'on');

for i = 1:numel(wf_list)
    wf = wf_list(i);
    wm = wm_list(i);

    % 避免 wf=0 时除零；这里 wf 最小是 0.001，仍然稳妥加个 eps
    theta_eff = atan(wm / (wf + eps));

    theta_shift = theta + theta_eff;
    cos_sq = cos(theta_shift).^2;

    r = 1 ./ (I + w2 * (beta * cos_sq));

    polarplot(pax, theta, r, ...
        'LineWidth', 2, ...
        'Color', cols{i}, ...
        'LineStyle', '-', ...
        'DisplayName', sprintf('\\eta_1=%g, \\eta_2=%g', wf, wm));
end

% 轴与标注
legend(pax, 'Location', 'bestoutside');
set(pax, 'ThetaZeroLocation', 'right', 'ThetaDir', 'counterclockwise');
thetaticks(0:30:330);
rticks('auto');
rticklabels(pax, {}); % 取消半径刻度标签

hold(pax, 'off');

exportgraphics(f, 'polar_plot.png', 'Resolution', 300);
