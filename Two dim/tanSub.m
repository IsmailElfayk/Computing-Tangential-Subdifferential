function [X] = tanSub(f, x0, epsilon, h)
    V = directionGen(epsilon);
    m= size(V,1);
    
    f0 = f(x0);
    c  = zeros(m, 1);
    for i = 1:m
        c(i) = ( f(x0 + h * V(i,:)) - f0 ) / h;
    end
    
    candidats = zeros(m, 2);
    for i = 1:m
        j = mod(i, m) + 1;             
        A = [V(i,:); V(j,:)];          
        b = [c(i);   c(j)];          
        if abs(det(A)) < 1e-14
            candidats(i,:) = [NaN NaN]; 
        else
            candidats(i,:) = (A \ b)';
        end
    end

    valide = ~any(isnan(candidats), 2);
    candidats = candidats(valide, :);

    tol = 1e-8;
    realisable = true(size(candidats, 1), 1);
    for k = 1:size(candidats, 1)
        if any(V * candidats(k,:)' > c + tol)
            realisable(k) = false;
        end
    end
    X_star = candidats(realisable, :);

    if size(X_star, 1) >= 2
        centre = mean(X_star, 1);
        angles = atan2(X_star(:,2) - centre(2), X_star(:,1) - centre(1));
        [~, idx] = sort(angles);
        X_star = X_star(idx, :);
    end

    
    fprintf('\n--- Sous-differentiel approche en x0 = [%.4f, %.4f] ---\n', x0);
    fprintf('Nombre de directions       : %d\n', m);
    fprintf('Sommets du polyedre trouves: %d\n', size(X_star, 1));
    X = X_star;
end