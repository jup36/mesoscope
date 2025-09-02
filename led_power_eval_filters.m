function [filtered_power_out, filtered_power_spectra] = led_power_eval_filters(power_resamp, filterMat)
% filterMat is the matrix whose columns are spectra of filters in the light pathway. 

norm_filterMat = filterMat ./ repmat(max(filterMat, [], 1), size(filterMat, 1), 1); 
prod_filters = prod(norm_filterMat, 2); 

filtered_power_spectra = power_resamp.*prod_filters; 

filtered_power_out = sum(filtered_power_spectra); 

end