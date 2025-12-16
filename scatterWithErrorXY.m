function scatterWithErrorXY(x, y,x1,y1,  errY, errX, color, capSize)
% scatterWithErrorXY - Scatter plot with error bars on both X and Y axes.
% 
% x, y     : Data points (vector)
% errY     : Error in Y (vector, same size as x)
% errX     : Error in X (vector, same size as x)
% color    : Color string or RGB triplet (e.g., 'r' or [0 0.5 0.8])
% capSize  : Size of the cap lines (optional)

if nargin < 6
    capSize = 0; % no caps by default
end



for i = 1:length(x)
    % Scatter point
    scatter(x(i), y(i), 36, color{i}, 'filled');
    hold on
    % Plot error bar Y
    errorbar(x(i), y(i), errY(i), ...
    'LineStyle','none','Color',color{i},'LineWidth',1);
    hold on
    % horizontal error line
    line([x1(i)-errX(i), x1(i)+errX(i)], [y1(i), y1(i)], ...
        'Color', color{i}, 'LineWidth', 0.7);
    
    % caps (optional)
    if capSize > 0
        % left cap
        line([x1(i)-errX(i), x1(i)-errX(i)], [y1(i)-capSize, y1(i)+capSize], ...
            'Color', color{i}, 'LineWidth', 0.5);
        % right cap
        line([x1(i)+errX(i), x1(i)+errX(i)], [y1(i)-capSize, y1(i)+capSize], ...
            'Color', color{i}, 'LineWidth', 0.5);
    end
end



end
