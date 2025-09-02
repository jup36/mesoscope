function [filtered_power_out, filtered_power_spectra] = led_power_eval(power_resamp, filt_resamp)
filtered_power_spectra = power_resamp.*(filt_resamp./max(filt_resamp)); 
filtered_power_out = sum(filtered_power_spectra); 
end