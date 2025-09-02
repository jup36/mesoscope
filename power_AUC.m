function [spectra_power] = power_AUC(spectra_transmission, power) 
%This function transforms a spectra transmission curve to a spectra power
% curve such that the integral of the spectra power curve equals to the
% LED output power. 
AUC = cumtrapz(spectra_transmission);
AUC_adj = AUC.*(power./AUC(end)); 
spectra_power = diff([AUC_adj(1); AUC_adj]); 
% figure; plot(cumtrapz(spectra_power));  
end