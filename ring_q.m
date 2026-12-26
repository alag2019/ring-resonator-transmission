function [Q,Qi,Qc,fsr,gapc] = ring_q(p,gap)
%RING_Q  Analytic loaded, intrinsic and coupling Q, FSR and critical-coupling gap.
[a,t] = ring_coefficients(p,gap); L = 2*pi*p.R; lam = p.lam0;
q = @(x) 2*pi*L*p.ng/lam/(2*acos(2*x/(1+x^2)));   % from the full width at half depth
Q = q(a*t); Qi = q(a); Qc = q(t); fsr = lam^2/(p.ng*L);
gapc = -p.d0*log(acos(a)*2*p.Lc0/(pi*sqrt(L*p.d0)));
end
