f  = @(x) abs(x(1)) + abs(x(2));
epsilon = 0.01 ;
h = 1e-10;
x0 = [0,0];

X = tanSub(f, x0, epsilon, h);
convex_hull(X)