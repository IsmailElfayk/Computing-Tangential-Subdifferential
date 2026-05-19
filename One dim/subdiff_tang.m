function sd = subdiff_tang(h, x_bar)

t1 = 1e-6;
t2 = 1e-8;

dh_p1 = (h(x_bar + t1) - h(x_bar)) / t1;
dh_p2 = (h(x_bar + t2) - h(x_bar)) / t2;
dh_m1 = (h(x_bar - t1) - h(x_bar)) / t1;
dh_m2 = (h(x_bar - t2) - h(x_bar)) / t2;

assert(abs(dh_p1 - dh_p2) < 1e-4 && isfinite(dh_p2), 'h'' does not exist at x_bar (d=+1)');
assert(abs(dh_m1 - dh_m2) < 1e-4 && isfinite(dh_m2), 'h'' does not exist at x_bar (d=-1)');

lambdas = linspace(0, 1, 50);
d_mids  = 2*lambdas - 1;
dh_mids = arrayfun(@(d) (h(x_bar + t2*d) - h(x_bar)) / t2, d_mids);
borne   = lambdas*dh_p2 + (1-lambdas)*dh_m2;

assert(all(dh_mids <= borne + 1e-8), 'h is not tangentially convex at x_bar');

sd = [-dh_m2, dh_p2];
fprintf('subdiff = [%.6f, %.6f]\n', sd(1), sd(2));
end