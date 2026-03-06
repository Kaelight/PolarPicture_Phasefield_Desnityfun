x = linspace(-1,1,10000);
l0_values = [0.2,0.3,0.5];

figure; hold on;

% 三种线型
styles = {'-','-','-'};
% 定义 phi1 颜色 (RGB 转 [0,1])
phi1_color = [
    42 157 142   % 绿色
    38  70  83   % 深青
    232 194 102  % 橙色
] / 255;
phi2_color = [38, 70, 83]/255;

for i = 1:length(l0_values)
    l0 = l0_values(i);
    phi2 = exp(-abs(2*x)/l0) .* (1 + abs(2*x)/l0);
    phi1 = exp(-abs(x)/l0);

    % phi1 蓝色
    plot(x, phi1, 'Color', phi1_color(i,:), 'LineWidth', 2, ...
        'LineStyle', styles{i}, ...
        'DisplayName', sprintf('2nd order'));

    % phi2 红色
    % plot(x, phi2, 'Color', phi2_color, 'LineWidth', 2, ...
    %     'LineStyle', styles{i}, ...
    %     'DisplayName', sprintf('4th order'));
end

xlabel('x');
ylabel('\phi(x)');
legend show;
box on; 
