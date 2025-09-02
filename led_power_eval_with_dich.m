function [filtered_power_out, filtered_power_spectra] = led_power_eval_with_dich(power_resamp, filt_resamp, dich_resamp, varargin)

filtered_power_spectra = power_resamp.*(filt_resamp./max(filt_resamp).*(dich_resamp./max(dich_resamp))); 

for jj = 1:length(varargin)
    filtered_power_spectra = filtered_power_spectra .* (varargin{jj}./max(varargin{jj})); 
end

filtered_power_out = sum(filtered_power_spectra); 

end