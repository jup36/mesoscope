function od_vec = transmission_to_optical_density(transmission_vec)
transmission_vec(transmission_vec <= 0)=eps;
if max(transmission_vec) >= 99
    od_vec = log10(100./transmission_vec);
elseif max(transmission_vec) <= 1
    od_vec = log10(100./(transmission_vec.*100));
else
    error("Transmission is expected to be 100 or 1!")
end
end