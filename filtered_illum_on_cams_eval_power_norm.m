function [filtered_power_out, filtered_power_spectra] = filtered_illum_on_cams_eval_power_norm(power_resamp, ex_filt_resamp, em_filt_resamp, dich_resamp)
filtered_power_spectra = (power_resamp./max(power_resamp)).* (ex_filt_resamp./max(ex_filt_resamp)) .* (em_filt_resamp./max(em_filt_resamp)) .* (dich_resamp./max(dich_resamp)); 
filtered_power_out = sum(filtered_power_spectra); 
end