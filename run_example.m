% Spectrum, extinction and loaded Q versus gap.
clear; close all; p = ring_parameters();
lam = linspace(736,740,20001)*1e-9; g = (20:5:400)*1e-9;
[~,~,~,fsr,gc] = ring_q(p,200e-9);
fprintf('FSR = %.4f nm, critical coupling gap = %.1f nm\n',fsr*1e9,gc*1e9);
for i = 1:numel(g), Tm(i) = min(ring_transmission(p,lam,g(i))); Q(i) = ring_q(p,g(i)); end %#ok<SAGROW>
figure('Color','w','Position',[100 100 950 330]);
subplot(1,3,1); plot(lam*1e9,ring_transmission(p,lam,200e-9)); grid on; xlabel('wavelength (nm)'); ylabel('transmission'); title('gap 200 nm');
subplot(1,3,2); plot(g*1e9,Tm,'LineWidth',1.5); hold on; xline(gc*1e9,'r--'); grid on; xlabel('gap (nm)'); ylabel('minimum transmission');
subplot(1,3,3); plot(g*1e9,Q,'LineWidth',1.5); grid on; xlabel('gap (nm)'); ylabel('loaded Q');
saveas(gcf,'example.png');
