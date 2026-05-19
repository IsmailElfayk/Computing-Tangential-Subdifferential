function [V] = directionGen(epsilon)
    n = 2*pi/epsilon;
    if mod(n, 1) == 0
        N = n;
    else
        N = fix(n) + 1;
    end
    epsilon = 2*pi/N;
    V = [1,0];

    for i=1:N-1
        V = [V; cos(i*epsilon), sin(i*epsilon)];
    end
    figure;
    quiver(zeros(N,1), zeros(N,1), V(:,1), V(:,2), 0);  % 0 disables auto-scaling
    axis equal;
    grid on;
    title('Direction Vectors');
    xlim([-1.5 1.5]);
    ylim([-1.5 1.5]);

end