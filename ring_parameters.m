function p = ring_parameters()
%RING_PARAMETERS  Example: silicon-nitride strip ring, TM mode, near 738 nm (SI units).
p.R      = 60e-6;      % ring radius
p.lam0   = 0.738e-6;   % reference wavelength
p.neff   = 1.5142;     % effective index at lam0
p.ng     = 1.758;      % group index
p.loss   = 80;         % round-trip propagation + bending loss, dB/cm
p.gamma  = 0.38;       % fractional power lost in the coupling region
p.d0     = 0.23179e-6; % decay length of coupling versus gap
p.Lc0    = 11.46e-6;   % coupling length extrapolated to zero gap
end
