h = @(x) max(x,x^3);
sd = subdiff_tang(h, 0);

g = @(x) -x+ sin(abs(x))/4;
sd = subdiff_tang(g, 0);


