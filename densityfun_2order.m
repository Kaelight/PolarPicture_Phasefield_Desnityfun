% —— 参数 ——
w2 = 0.25;
alpha =1;
beta_1 = [0,10,-0.5,-2].*alpha;      % 三组 beta
beta_2 = [0,0,0,0].*alpha;      % 三组 beta

% 角度（0~2π）
theta = linspace(0, 2*pi, 720);

shift_deg = 0;  % 偏移量
theta_shift = theta - deg2rad(shift_deg);

sin_sq = sin(theta_shift).^2;
cos_sq = cos(theta_shift).^2;
sin_fq = sin(theta_shift).^4;

% 颜色
c1 = [38, 70, 83]   / 255;  % 深蓝绿色
c2 = [42, 157, 142] / 255;  % 青绿色
c3 = [233, 196, 107]/ 255;  % 浅黄色
cols = {c1, c2, c3, c2, c3};
I = [1,1,1,1];

% —— 极坐标作图（关键：显式用 polaraxes） ——
f = figure;
pax = polaraxes('Parent', f);
hold(pax, 'on');

for k = 1:length(beta_1)

        % —— 线型：前3条实线，后3条虚线 ——
    if k <= 3
        ls = '-';      % 实线
    else
        ls = '-.';     % 虚线
    end

    r = 1./(I(k) + w2 * (beta_1(k) * sin_sq+beta_2(k) * cos_sq));
    polarplot(pax, theta, r, ...
        'LineWidth', 2, ...
        'Color', cols{k}, ...
        'LineStyle', ls, ...
        'DisplayName', sprintf('\\beta_1 = %g, \\beta_2 = %g', beta_1(k), beta_2(k)));
end


% 轴与标注
legend(pax, 'Location', 'bestoutside');
set(pax, 'ThetaZeroLocation', 'right', 'ThetaDir', 'counterclockwise'); % 0°在上、顺时针
thetaticks(0:30:330);
rticks('auto');
rticklabels(pax, {})  % 取消半径刻度标签
%title(pax, 'g(\psi) for different \beta');

% 去掉图例、网格和刻度
% legend(pax, 'off');          
% pax.ThetaColor = 'none';     
% pax.RColor = 'none';         
% pax.GridColor = 'none'; 
% pax.RTick = 0:0.2:1;
% pax.RGrid = 'on';
hold(pax, 'off');

exportgraphics(f, 'polar_plot.png', 'Resolution', 300);