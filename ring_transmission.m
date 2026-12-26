function T = ring_transmission(p,lam,gap)
%RING_TRANSMISSION  Through-port power of a ring coupled to one bus waveguide.
%   p from ring_parameters, lam wavelengths (m), gap bus-ring gap (m)
[a,t] = ring_coefficients(p,gap);
n = p.ng + lam*(p.neff-p.ng)/p.lam0;           % linear dispersion with group index ng
c = cos(2*pi*n./lam*2*pi*p.R);
T = (1-p.gamma)*(a^2+t^2-2*a*t*c)./(1+(a*t)^2-2*a*t*c);
end
