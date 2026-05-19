function convex_hull(X_star)
% DRAW_CONVEX_HULL Draw convex hull of 2D points
%
% Input:
%   X_star : N x 2 matrix, each row is a point [x,y]

    % Check input dimensions
    if size(X_star,2) ~= 2
        error('X_star must be an N x 2 matrix.');
    end

    % Compute convex hull indices
    K = convhull(X_star(:,1), X_star(:,2));

    % Plot points
    figure;
    plot(X_star(:,1), X_star(:,2), 'bo', 'MarkerFaceColor', 'b');
    hold on;

    % Plot convex hull
    plot(X_star(K,1), X_star(K,2), 'r-', 'LineWidth', 2);

    % Formatting
    axis equal;
    grid on;
    xlabel('x');
    ylabel('y');
    title('Convex Hull of X\_star');
    legend('Points', 'Convex Hull');
    hold off;
end