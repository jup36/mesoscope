function interp_spectra_ = interp_spectra(freq_spectra, xq)
x = freq_spectra(:, 1);
v = freq_spectra(:, 2);
vql = interp1(x, v, xq);
vql(isnan(vql)) = 0;
interp_spectra_ = [xq; vql]';
clear x v vql var ans
end