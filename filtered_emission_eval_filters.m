function [filtered_emit_sum, filtered_emit_spectra] = filtered_emission_eval_filters(emit_resamp, filterMat)
% filterMat is the matrix whose columns are spectra of filters in the light pathway. 
norm_filterMat = filterMat ./ repmat(max(filterMat, [], 1), size(filterMat, 1), 1); 
prod_filters = prod(norm_filterMat, 2); 

filtered_emit_spectra = emit_resamp.*prod_filters; 
filtered_emit_sum = sum(filtered_emit_spectra); 
end



