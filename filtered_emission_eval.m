function [filtered_emit_sum, filtered_emit_spectra] = filtered_emission_eval(emit_resamp, em_filt_resamp, dich_resamp)
filtered_emit_spectra = emit_resamp.*(em_filt_resamp./max(em_filt_resamp)).*(dich_resamp./max(dich_resamp)); 
filtered_emit_sum = sum(filtered_emit_spectra); 
end
