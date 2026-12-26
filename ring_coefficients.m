function [a,t] = ring_coefficients(p,gap)
%RING_COEFFICIENTS  Round-trip amplitude a and self-coupling amplitude t.
L = 2*pi*p.R; alpha = p.loss*100*log(10)/10;    % power loss, 1/m
a = sqrt(1-p.gamma)*exp(-alpha*L/2);
t = abs(cos(pi/(2*p.Lc0)*exp(-gap/p.d0)*sqrt(L*p.d0)));
end
