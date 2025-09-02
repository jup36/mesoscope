function spectra_in_transmission = od_to_transmission(spectra_in_od)
%This function transforms the spectra in optical density to the spectra in
% transmission. 
spectra_in_transmission = 100./(10.^spectra_in_od); 
end