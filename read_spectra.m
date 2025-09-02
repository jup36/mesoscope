spectra_path = '/Users/jp3025/Library/CloudStorage/GoogleDrive-jp3025@princeton.edu/My Drive/Mesomapping_project/light_spectra'; 
cd(spectra_path)
fig_path = '/Users/jp3025/Library/CloudStorage/GoogleDrive-jp3025@princeton.edu/My Drive/Mesomapping_project/light_spectra/Figure'; 

%% Fluorescent imaging
% EGFP (https://www.fpbase.org/protein/egfp/)
egfp.tab = readtable(fullfile(spectra_path, 'egfp_spectra_od.csv')); % read the egfp spectra
egfp.ex_od = [egfp.tab.Wavelength, egfp.tab.EGFPEX]; % 490nm at peak
egfp.em_od = [egfp.tab.Wavelength, egfp.tab.EGFPEM]; % 510nm
egfp.ex_tr = [egfp.tab.Wavelength, od_to_transmission(egfp.ex_od(:, 2))]; % 490nm at peak
egfp.em_tr = [egfp.tab.Wavelength, od_to_transmission(egfp.em_od(:, 2))]; % 510nm

figure(100); hold on;
title("EGFP Spectra (%)")
plot(egfp.ex_tr(:,1), egfp.ex_tr(:,2), 'k', 'LineWidth', 2);
plot(egfp.em_tr(:,1), egfp.em_tr(:,2), 'k:', 'LineWidth', 2); hold off;
set(gca, 'Xlim',[300, 900])
legend('EGFP EX', 'EGFP EM', 'FontSize', 14)
% print(fullfile(fig_path, 'EGFP_spectra_excitation_emission_transmission'), '-vector', '-dpdf')

figure(101); hold on;
title("EGFP Spectra (OD)")
plot(egfp.ex_od(:,1), egfp.ex_od(:,2), 'k', 'LineWidth', 2);
plot(egfp.em_od(:,1), egfp.em_od(:,2), 'k:', 'LineWidth', 2); hold off;
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 3])
set(gca, 'YDir', 'reverse')
set(gca, 'TickDir', 'out')
legend('EGFP EX', 'EGFP EM', 'FontSize', 14)
% print(fullfile(fig_path, 'EGFP_spectra_excitation_emission_od'), '-vector', '-dpdf')

% jRGECO1a (https://www.fpbase.org/protein/jrgeco1a/) 
jrgeco1a.tab = readtable(fullfile(spectra_path, 'jrgeco1a_spectra_od.csv')); % read the jrgeco1a spectra
jrgeco1a.ex_fre_od = [table2array(jrgeco1a.tab(:, 1)), table2array(jrgeco1a.tab(:, 3))]; % 578nm at peak
jrgeco1a.ex_sat_od = [table2array(jrgeco1a.tab(:, 1)), table2array(jrgeco1a.tab(:, 5))]; % 565nm
jrgeco1a.em_fre_od = [table2array(jrgeco1a.tab(:, 1)), table2array(jrgeco1a.tab(:, 2))]; % 599nm
jrgeco1a.em_sat_od = [table2array(jrgeco1a.tab(:, 1)), table2array(jrgeco1a.tab(:, 4))]; % 588nm

jrgeco1a.ex_fre_tr = [table2array(jrgeco1a.tab(:, 1)), od_to_transmission(jrgeco1a.ex_fre_od(:, 2))]; % 578nm at peak
jrgeco1a.ex_sat_tr = [table2array(jrgeco1a.tab(:, 1)), od_to_transmission(jrgeco1a.ex_sat_od(:, 2))]; % 565nm
jrgeco1a.em_fre_tr = [table2array(jrgeco1a.tab(:, 1)), od_to_transmission(jrgeco1a.em_fre_od(:, 2))]; % 599nm
jrgeco1a.em_sat_tr = [table2array(jrgeco1a.tab(:, 1)), od_to_transmission(jrgeco1a.em_sat_od(:, 2))]; % 588nm

figure(102); hold on; 
title("jrgeco1a Spectra Ca2+ Saturated (%)")
plot(jrgeco1a.ex_sat_tr(:,1), jrgeco1a.ex_sat_tr(:,2), 'k', 'LineWidth', 2);
plot(jrgeco1a.em_sat_tr(:,1), jrgeco1a.em_sat_tr(:,2), 'k:', 'LineWidth', 2); hold off; hold off;  
set(gca, 'Xlim',[300, 900])
legend('jrgeco1a EX', 'jrgeco1a EM', 'FontSize', 14)
%print(fullfile(fig_path, 'jrgeco1a_calcium_saturated_spectra_excitation_emission_transmission'), '-vector', '-dpdf')

figure(103); hold on; 
title("jrgeco1a Spectra Ca2+ free (%)")
plot(jrgeco1a.ex_fre_tr(:,1), jrgeco1a.ex_fre_tr(:,2), 'k', 'LineWidth', 2);
plot(jrgeco1a.em_fre_tr(:,1), jrgeco1a.em_fre_tr(:,2), 'k:', 'LineWidth', 2); hold off; hold off;  
set(gca, 'Xlim',[300, 900])
legend('jrgeco1a EX', 'jrgeco1a EM', 'FontSize', 14)
%print(fullfile(fig_path, 'jrgeco1a_calcium_free_spectra_excitation_emission_transmission'), '-vector', '-dpdf')

figure(104); hold on; 
title("jrgeco1a Spectra Ca2+ Saturated (OD)")
plot(jrgeco1a.ex_sat_od(:,1), jrgeco1a.ex_sat_od(:,2), 'k', 'LineWidth', 2);
plot(jrgeco1a.em_sat_od(:,1), jrgeco1a.em_sat_od(:,2), 'k:', 'LineWidth', 2); hold off; hold off;  
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 3])
set(gca, 'YDir', 'reverse')
set(gca, 'TickDir', 'out')
legend('jrgeco1a EX', 'jrgeco1a EM', 'FontSize', 14)
%print(fullfile(fig_path, 'jrgeco1a_calcium_saturated_spectra_excitation_emission_od'), '-vector', '-dpdf')

figure(105); hold on; 
title("jrgeco1a Spectra Ca2+ Free(OD)")
plot(jrgeco1a.ex_fre_od(:,1), jrgeco1a.ex_fre_od(:,2), 'k', 'LineWidth', 2);
plot(jrgeco1a.em_fre_od(:,1), jrgeco1a.em_fre_od(:,2), 'k:', 'LineWidth', 2); hold off; hold off;  
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 3])
set(gca, 'YDir', 'reverse')
set(gca, 'TickDir', 'out')
legend('jrgeco1a EX', 'jrgeco1a EM', 'FontSize', 14)
%print(fullfile(fig_path, 'jrgeco1a_calcium_free_spectra_excitation_emission_ca_free_od'), '-vector', '-dpdf')

%% LEDs 
% Blue LED (M470L5, Thorlabs, 809-1162mW, 1000 mA, 80 deg) 
led_blue_470.tab = readtable(fullfile(spectra_path, 'M470L5_Data.xlsx')); % read the egfp spectra
led_blue_470.tr = [led_blue_470.tab.Wavelength_nm_, led_blue_470.tab.NormalizedIntensity.*100]; % transmission
led_blue_470.od = [led_blue_470.tab.Wavelength_nm_, transmission_to_optical_density(led_blue_470.tab.NormalizedIntensity)]; % optical density 
led_blue_470.power = 809; % Min LED output power 
%led_blue_470.spectra_power = [led_blue_470.tab.Wavelength_nm_, power_AUC(led_blue_470.tr(:, 2), led_blue_470.power)]; % Power should be calculated after interpolation!

% Blue LED (M470L5) transmission
figure(300); hold on; 
title("Blue LED (470 nm) Spectra (%)")
plot(led_blue_470.tr(:,1), led_blue_470.tr(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 100])
set(gca, 'TickDir', 'out')
hold off; 
print(fullfile(fig_path, 'Blue_LED_M470L5_tr'), '-vector', '-dpdf')

% Blue LED (M470L5) OD
figure(301); hold on 
title("Blue LED (470 nm) Spectra (OD)")
plot(led_blue_470.od(:,1), led_blue_470.od(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 3])
set(gca, 'YDir','reverse')
set(gca, 'TickDir', 'out')
hold off; 
print(fullfile(fig_path, 'Blue_LED_M470L5_od'), '-vector', '-dpdf')

% Mint LED (MINTL5 (554nm), Thorlabs, 650-815mW, 1225 mA, 120 deg)
led_mint_554.tab = readtable(fullfile(spectra_path, 'MINT554L5_data.xlsx')); % read the egfp spectra
led_mint_554.tr = [led_mint_554.tab.Wavelength_nm_, led_mint_554.tab.NormalizedIntensity.*100]; % transmission
led_mint_554.od = [led_mint_554.tab.Wavelength_nm_, transmission_to_optical_density(led_mint_554.tab.NormalizedIntensity)]; % optical density 
led_mint_554.power = 650; % Min LED output power 
% led_mint_554.spectra_power = [led_mint_554.tab.Wavelength_nm_, power_AUC(led_mint_554.tr(:, 2), led_mint_554.power)]; % Power should be calculated after interpolation!

% Mint LED (MINTL5, 554nm) transmission
figure(302); hold on; 
title("Mint LED (554 nm) Spectra (%)")
plot(led_mint_554.tr(:,1), led_mint_554.tr(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'TickDir', 'out')
hold off; 
% print(fullfile(fig_path, 'Mint_LED_MINTL5_554nm_tr'), '-vector', '-dpdf')

% Mint LED (MINTL5, 554nm) OD
figure(303); hold on 
title("Mint LED (554 nm) Spectra (OD)")
plot(led_mint_554.od(:,1), led_mint_554.od(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
set(gca, 'YDir','reverse')
set(gca, 'TickDir', 'out')
hold off; 
% print(fullfile(fig_path, 'Mint_LED_MINTL5_554nm_od'), '-vector', '-dpdf')

% Lime LED (M565L3(565nm), Thorlabs, 880-979mW, 1000 mA, 125 deg)
led_lime_565.tab = readtable(fullfile(spectra_path, 'M565L3_data.xlsx')); % read the egfp spectra
led_lime_565.tr = [led_lime_565.tab.Wavelength_nm_, led_lime_565.tab.NormalizedIntensity.*100]; % transmission
led_lime_565.od = [led_lime_565.tab.Wavelength_nm_, transmission_to_optical_density(led_lime_565.tab.NormalizedIntensity)]; % optical density 
led_lime_565.power = 880; % Min LED output power 
% led_lime_565.spectra_power = [led_lime_565.tab.Wavelength_nm_, power_AUC(led_lime_565.tr(:, 2), led_lime_565.power)]; % Power should be calculated after interpolation!

% Lime LED (M565L3, 565nm) transmission
figure(304); hold on; 
title("Lime LED (565 nm) Spectra (%)")
plot(led_lime_565.tr(:,1), led_lime_565.tr(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'TickDir', 'out')
hold off; 
% print(fullfile(fig_path, 'Lime_LED_M565L3_565nm_tr'), '-vector', '-dpdf')

% Lime LED (M565L3, 565nm) OD
figure(305); hold on 
title("Lime LED (565 nm) Spectra (OD)")
plot(led_lime_565.od(:,1), led_lime_565.od(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
set(gca, 'YDir','reverse')
set(gca, 'TickDir', 'out')
hold off; 
% print(fullfile(fig_path, 'Lime_LED_M565L3_565nm_od'), '-vector', '-dpdf')

% Yellow LED (M590L4, Thorlabs, 230-300mW, 1000mA, 80deg) 
led_yellow_590.tab = readtable(fullfile(spectra_path, 'M590L4_data.xlsx')); % read the egfp spectra
led_yellow_590.tr = [led_yellow_590.tab.Wavelength_nm_, led_yellow_590.tab.NormalizedIntensity.*100]; 
led_yellow_590.od = [led_yellow_590.tab.Wavelength_nm_, transmission_to_optical_density(led_yellow_590.tab.NormalizedIntensity)]; 
led_yellow_590.power = 230; % Min LED output power 
% led_yellow_590.spectra_power = [led_yellow_595.tab.Wavelength_nm_, power_AUC(led_yellow_590.tr(:, 2), led_yellow_590.power)]; 

% Yellow LED (M590L4) transmission
figure(306); hold on; 
title("Yellow LED (590 nm) Spectra (%)")
plot(led_yellow_590.tr(:,1), led_yellow_590.tr(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 100])

% Yellow LED (M590L4) OD
figure(307); hold on; 
title("Yellow LED (590 nm) Spectra (OD)")
plot(led_yellow_590.od(:,1), led_yellow_590.od(:,2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])

% % Yellow LED (M595L4) power % Power should be calculated after interpolation!
% figure(304); hold on; 
% title("Yellow LED (590 nm) Spectra (power)")
% plot(led_yellow_590.spectra_power(:,1), led_yellow_590.spectra_power(:, 2)); 
% set(gca, 'Xlim',[300, 900])

% Yellow LED (M595L4, Thorlabs, 230-300mW, 1000mA, 80deg) 
led_yellow_595.tab = readtable(fullfile(spectra_path, 'M595L4_data.xlsx')); % read the egfp spectra
led_yellow_595.tr = [led_yellow_595.tab.Wavelength_nm_, led_yellow_595.tab.NormalizedIntensity.*100]; 
led_yellow_595.od = [led_yellow_595.tab.Wavelength_nm_, transmission_to_optical_density(led_yellow_595.tab.NormalizedIntensity)]; 
led_yellow_595.power = 820; % Min LED output power 
%led_yellow_595.spectra_power = [led_yellow_595.tab.Wavelength_nm_, power_AUC(led_yellow_595.tr(:, 2), led_yellow_595.power)]; % Power should be calculated after interpolation!

% Yellow LED (M595L4) transmission
figure(308); hold on; 
title("Yellow LED (595 nm) Spectra (%)")
plot(led_yellow_595.tr(:,1), led_yellow_595.tr(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 100])

% Yellow LED (M595L4) OD
figure(309); hold on; 
title("Yellow LED (595 nm) Spectra (OD)")
plot(led_yellow_595.od(:,1), led_yellow_595.od(:,2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])

% % Yellow LED (M595L4) power % Power should be calculated after interpolation!
% figure(307); hold on; 
% title("Yellow LED (595 nm) Spectra (power)")
% plot(led_yellow_595.spectra_power(:,1), led_yellow_595.spectra_power(:, 2)); 
% set(gca, 'Xlim',[300, 900])
% 
% figure(308); hold on; 
% title("Yellow LED, M590L4 vs. M595L4") 
% plot(led_yellow_590.spectra_power(:,1), led_yellow_590.spectra_power(:, 2)); 
% plot(led_yellow_595.spectra_power(:,1), led_yellow_595.spectra_power(:, 2)); 
% set(gca, 'Xlim',[300, 900])
% % print(fullfile(fig_path, 'Yellow_LED_M590L4_vs_M595L4_power'), '-vector', '-dpdf')

%% green backscattering LED (M530L4, Thorlabs, 370-480mW, 1000mA, 80deg)
led_green_530.tab = readtable(fullfile(spectra_path, 'M530L4_data.xlsx')); % read the egfp spectra
led_green_530.tr = [led_green_530.tab.Wavelength_nm_, led_green_530.tab.NormalizedIntensity.*100]; 
led_green_530.od = [led_green_530.tab.Wavelength_nm_, transmission_to_optical_density(led_green_530.tab.NormalizedIntensity)]; 
led_green_530.power = 370; % Min LED output power 
%led_green_530.spectra_power = [led_green_530.tab.Wavelength_nm_, power_AUC(led_green_530.tr(:, 2), led_green_530.power)]; % Power should be calculated after interpolation!

% Green LED (M530L4) transmission
figure(310); hold on; 
title("Green LED (530 nm) Spectra (%)")
plot(led_green_530.tr(:,1), led_green_530.tr(:,2)); 
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 100])
% print(fullfile(fig_path, 'Green_LED_M530L4_tr'), '-vector', '-dpdf')

% Green LED (M530L4) OD
figure(311); hold on; 
title("Green LED (530 nm) Spectra (OD)")
plot(led_green_530.od(:,1), led_green_530.od(:, 2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 7])
% print(fullfile(fig_path, 'Green_LED_M530L4_od'), '-vector', '-dpdf')

% % Green LED (M530L4) power % Power should be calculated after interpolation!
% figure(307); hold on; 
% title("Green LED (530 nm) Spectra (power)")
% plot(led_green_530.spectra_power(:,1), led_green_530.spectra_power(:, 2)); 
% set(gca, 'Xlim',[300, 900])
% % print(fullfile(fig_path, 'Green_LED_M530L4_power'), '-vector', '-dpdf')

%% red backscattering LED (M590L4, Thorlabs, 230-300mW, 1000mA, 80deg) 
% Viloet LED
led_violet_395.tab = readtable(fullfile(spectra_path, 'M395L5_data.xlsx')); % read the egfp spectra
led_violet_395.tr = [led_violet_395.tab.Wavelength_nm_, led_violet_395.tab.NormalizedIntensity.*100]; % transmission
led_violet_395.od = [led_violet_395.tab.Wavelength_nm_, transmission_to_optical_density(led_violet_395.tab.NormalizedIntensity)]; % optical density 
led_violet_395.power = 1130; % Min LED output power 

%% Excitation and Emission Filters (OD = log10(100/%T))
%filts = readtable(fullfile(spectra_path, 'excitation_emission_spectra.csv'), 'Format', 'auto'); % read the egfp spectra
% FF01-466/40 (Blue excitation filter) https://www.idex-hs.com/store/product-detail/ff01_466_40_25/fl-004477 
filt_466 = readtable(fullfile(spectra_path, 'FF01-466_40_Spectrum.txt')); 
exfilt_blue_466.tr = [filt_466.Var1, filt_466.Var2.*100]; 
exfilt_blue_466.od = [filt_466.Var1, transmission_to_optical_density(filt_466.Var2)];

% FF01-473/10-25 (Blue excitation filter) https://www.idex-hs.com/store/product-detail/ff01_473_10_25/fl-003323
filt_473 = readtable(fullfile(spectra_path, 'FF01-473_10_Spectrum.txt')); 
exfilt_blue_473.tr = [filt_473.Var1, filt_473.Var2.*100]; 
exfilt_blue_473.od = [filt_473.Var1, transmission_to_optical_density(filt_473.Var2)];

% FF01-480/17-25 (Blue excitation filter) https://www.idex-hs.com/store/product-detail/ff01_480_17_25/fl-004479
filt_480 = readtable(fullfile(spectra_path, 'FF01-480_17_Spectrum.txt')); 
exfilt_blue_480.tr = [filt_480.Var1, filt_480.Var2.*100]; 
exfilt_blue_480.od = [filt_480.Var1, transmission_to_optical_density(filt_480.Var2)];

% FF01-525/45-25 (Green emission filter) https://www.idex-hs.com/store/product-detail/ff01_525_45_25/fl-004680
filt_525 = readtable(fullfile(spectra_path, 'FF01-525_45_Spectrum.txt')); 
emfilt_green_525.tr = [filt_525.Var1, filt_525.Var2.*100]; 
emfilt_green_525.od = [filt_525.Var1, transmission_to_optical_density(filt_525.Var2)]; 

% FF01-530/43-25 (Green emission filter) https://www.idex-hs.com/store/product-detail/ff01_530_43_25/fl-004549
filt_530 = readtable(fullfile(spectra_path, 'FF01-530_43_Spectrum.txt')); 
emfilt_green_530.tr = [filt_530.Var1, filt_530.Var2.*100]; 
emfilt_green_530.od = [filt_530.Var1, transmission_to_optical_density(filt_530.Var2)]; 

% plot EGFP/GCaMP excitation and emission spectra (OD)
figure; hold on; 
plot(exfilt_blue_473.od(:,1), exfilt_blue_473.od(:,2), 'Color', [30, 144, 255]./255); % 473 blue ex
plot(exfilt_blue_480.od(:,1), exfilt_blue_480.od(:,2), 'Color', [30, 144, 255]./255); % 480 blue ex
plot(emfilt_green_525.od(:,1), emfilt_green_525.od(:,2), 'Color', [57, 181, 74]./255); % 525 green em
plot(emfilt_green_530.od(:,1), emfilt_green_530.od(:,2), 'Color', [57, 181, 74]./255); % 530 green em
plot(egfp.em_od(:, 1), egfp.em_od(:, 2)) % EGFP
plot(egfp.ex_od(:, 1), egfp.ex_od(:, 2)) % EGFP
set(gca, 'YDir', 'reverse')
set(gca, 'TickDir', 'out')
xlim([300 1000])
% print(fullfile(fig_path, 'GFP_GCaMP_excitation_emission_spectra'), '-vector', '-dpdf')

% FF01-556/20-25 (Yellow excitation filter) https://www.idex-hs.com/store/product-detail/ff01_556_20_25/fl-004552
filt_556 = readtable(fullfile(spectra_path, 'FF01-556_20_Spectrum.txt')); 
exfilt_yellow_556.tr = [filt_556.Var1, filt_556.Var2.*100]; 
exfilt_yellow_556.od = [filt_556.Var1, transmission_to_optical_density(filt_556.Var2)]; 

% FF01-578/21-25 (Yellow excitation filter) https://www.idex-hs.com/store/product-detail/ff01_578_21_25/fl-004616
filt_578 = readtable(fullfile(spectra_path, 'FF01-578_21_Spectrum.txt')); 
exfilt_yellow_578.tr = [filt_578.Var1, filt_578.Var2.*100]; 
exfilt_yellow_578.od = [filt_578.Var1, transmission_to_optical_density(filt_578.Var2)];  

% FF01-629/56-25 (Red emission filter) https://www.idex-hs.com/store/product-detail/ff01_629_56_25/fl-003806
filt_629 = readtable(fullfile(spectra_path, 'FF01-629_56_Spectrum.txt')); 
emfilt_red_629.tr = [filt_629.Var1, filt_629.Var2.*100]; 
emfilt_red_629.od = [filt_629.Var1, transmission_to_optical_density(filt_629.Var2)]; 

% FF01-630/92-25 (Red emission filter) https://www.idex-hs.com/store/product-detail/ff01_630_92_25/fl-004089
filt_630 = readtable(fullfile(spectra_path, 'FF01-630_92_Spectrum.txt')); 
emfilt_red_630.tr = [filt_630.Var1, filt_630.Var2.*100]; 
emfilt_red_630.od = [filt_630.Var1, transmission_to_optical_density(filt_630.Var2)]; 

% plot jrgeco1a excitation and emission spectra (OD)
figure; hold on; 
plot(exfilt_yellow_556.od(:,1), exfilt_yellow_556.od(:,2), 'Color', [252, 238, 33]./255); % 556 yellow ex
plot(exfilt_yellow_578.od(:,1), exfilt_yellow_578.od(:,2), 'Color', [252, 238, 33]./255); % 578 yellow ex
plot(emfilt_red_629.od(:,1), emfilt_red_629.od(:,2), 'Color', [237, 28, 36]./255); % 629 red em
plot(emfilt_red_630.od(:,1), emfilt_red_630.od(:,2), 'Color', [237, 28, 36]./255); % 630 red em
plot(jrgeco1a.em_sat_od(:, 1), jrgeco1a.em_sat_od(:, 2)) % jrgeco1a
plot(jrgeco1a.ex_sat_od(:, 1), jrgeco1a.ex_sat_od(:, 2)) % jrgeco1a
set(gca, 'YDir', 'reverse')
set(gca, 'TickDir', 'out')
xlim([300 1000])
% print(fullfile(fig_path, 'jrgeco1a_excitation_emission_spectra'), '-vector', '-dpdf')

%% Dichroic mirrors
% 558nm
dich_558.tab = readtable(fullfile(spectra_path, 'FPbase_Spectra_OD.csv')); 
dich_558.tab.Properties.VariableNames = {'wavelength', 'spectra_od'};

dich_558.od = [dich_558.tab.wavelength, dich_558.tab.spectra_od]; 
dich_558.tr = [dich_558.tab.wavelength, od_to_transmission(dich_558.od(:, 2))]; 

figure(500); hold on; 
title("Dichroic 558 spectra (od)")
plot(dich_558.od(:, 1), dich_558.od(:, 2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
% print(fullfile(fig_path, 'dichroic_558_spectra_od'), '-vector', '-dpdf')

figure(501); hold on; 
title("Dichroic 558 spectra (%)")
plot(dich_558.tr(:, 1), dich_558.tr(:, 2)); 
set(gca, 'Xlim',[300, 900])

% Alluxa 560 ULTRA Longpass dichroic beamsplitter (560DM-50x70 in the scope) 
dich_560a.tab = readtable(fullfile(spectra_path, 'alluxa_560_dichroic_beamsplitter_od.xls')); % read the ff01-629_56 spectra
dich_560a.tab.Properties.VariableNames = {'wavelength', 'spectra_od'};

dich_560a.od = [dich_560a.tab.wavelength, dich_560a.tab.spectra_od]; 
dich_560a.tr = [dich_560a.tab.wavelength, od_to_transmission(dich_560a.od(:, 2))]; 

figure(502); hold on; 
title("Dichroic 560a spectra (od)")
plot(dich_560a.od(:, 1), dich_560a.od(:, 2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
% print(fullfile(fig_path, 'dichroic_560a_spectra_od'), '-vector', '-dpdf')

figure(503); hold on; 
title("Dichroic 560 spectra (%)")
plot(dich_560a.tr(:, 1), dich_560a.tr(:, 2)); 
set(gca, 'Xlim',[300, 900])
% print(fullfile(fig_path, 'dichroic_560_spectra_tr'), '-vector', '-dpdf')

% FF560-FDi01-50x70
dich_560.tab = readtable(fullfile(spectra_path, 'FF560_FDi01.txt'));  
dich_560.tab.Properties.VariableNames = {'wavelength', 'spectra_tr'};

dich_560.tr = [dich_560.tab.wavelength, dich_560.tab.spectra_tr]; 
dich_560.od = [dich_560.tab.wavelength, transmission_to_optical_density(dich_560.tr(:, 2))]; 

figure(504); hold on; 
title("Dichroic 560 spectra (od)")
plot(dich_560.od(:, 1), dich_560.od(:, 2)); 
plot(dich_560a.od(:, 1), dich_560a.od(:, 2)); 
legend('FF560', 'Alluxa560', 'FontSize', 14, 'location', 'southeast')
set(gca, 'YDir','reverse', 'TickDir', 'out')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 5])
grid on
print(fullfile(fig_path, 'dichroic_560_spectra_od'), '-vector', '-dpdf')

figure(505); hold on; 
title("Dichroic 560 spectra (%)")
plot(dich_560.tr(:, 1), dich_560.tr(:, 2)); 
plot(dich_560a.tr(:, 1), dich_560a.tr(:, 2)./100); 
set(gca, 'Xlim',[300, 900])
% print(fullfile(fig_path, 'dichroic_560_spectra_tr'), '-vector', '-dpdf')

% FF580-FDi01-50x70
dich_580.tab = readtable(fullfile(spectra_path, 'FF580_FDi01.txt'));  
dich_580.tab.Properties.VariableNames = {'wavelength', 'spectra_tr'};

dich_580.tr = [dich_580.tab.wavelength, dich_580.tab.spectra_tr]; 
dich_580.od = [dich_580.tab.wavelength, transmission_to_optical_density(dich_580.tr(:, 2))]; 

figure(506); hold on; 
title("Dichroic 580 spectra (od)")
plot(dich_580.od(:, 1), dich_580.od(:, 2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
% print(fullfile(fig_path, 'dichroic_580_spectra_od'), '-vector', '-dpdf')

figure(507); hold on; 
title("Dichroic 580 spectra (%)")
plot(dich_580.tr(:, 1), dich_580.tr(:, 2)); 
set(gca, 'Xlim',[300, 900])
% print(fullfile(fig_path, 'dichroic_580_spectra_tr'), '-vector', '-dpdf')

% FF538-FDi01-50x70
dich_538.tab = readtable(fullfile(spectra_path, 'FF538_FDi01.txt'));  
dich_538.tab.Properties.VariableNames = {'wavelength', 'spectra_tr'};

dich_538.tr = [dich_538.tab.wavelength, dich_538.tab.spectra_tr]; 
dich_538.od = [dich_538.tab.wavelength, transmission_to_optical_density(dich_538.tr(:, 2))]; 

figure(508); hold on; 
title("Dichroic 538 spectra (od)")
plot(dich_538.od(:, 1), dich_538.od(:, 2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
% print(fullfile(fig_path, 'dichroic_538_spectra_od'), '-vector', '-dpdf')

figure(509); hold on; 
title("Dichroic 538 spectra (%)")
plot(dich_538.tr(:, 1), dich_538.tr(:, 2)); 
set(gca, 'Xlim',[300, 900])
% print(fullfile(fig_path, 'dichroic_538_spectra_tr'), '-vector', '-dpdf')

% Alluxa 537 ULTRA Longpass dichroic beamsplitter
dich_537a.tab = readtable(fullfile(spectra_path, 'alluxa_537_dichroic_beamsplitter_od.xls')); % read the ff01-629_56 spectra
dich_537a.tab.Properties.VariableNames = {'wavelength', 'spectra_od'};

dich_537a.od = [dich_537a.tab.wavelength, dich_537a.tab.spectra_od]; 
dich_537a.tr = [dich_537a.tab.wavelength, od_to_transmission(dich_537a.od(:, 2))]; 

figure(510); hold on; 
title("Dichroic 537a spectra (od)")
plot(dich_537a.od(:, 1), dich_537a.od(:, 2)); 
set(gca, 'YDir','reverse')
set(gca, 'Xlim',[300, 900])
set(gca, 'Ylim',[0, 9])
% print(fullfile(fig_path, 'dichroic_537a_spectra_od'), '-vector', '-dpdf')

figure(511); hold on; 
title("Dichroic 537 spectra (%)")
plot(dich_537a.tr(:, 1), dich_537a.tr(:, 2)); 
set(gca, 'Xlim',[300, 900])
% print(fullfile(fig_path, 'dichroic_537_spectra_tr'), '-vector', '-dpdf')

% FF506-Di03-25x36
dich_506.tab = readtable(fullfile(spectra_path, 'FF506-Di03.txt'));  
dich_506.tab.Properties.VariableNames = {'wavelength', 'spectra_tr'};

dich_506.tr = [dich_506.tab.wavelength, dich_506.tab.spectra_tr]; 
dich_506.od = [dich_506.tab.wavelength, transmission_to_optical_density(dich_506.tr(:, 2))]; 

%% save data
save(fullfile(spectra_path, 'spectra_ex_em'), 'egfp*', 'jrgeco1a*', 'ex*', 'em*', 'dich*', 'led*', '-append')

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function od_vec = transmission_to_optical_density(transmission_vec)
transmission_vec(transmission_vec <= 0)=eps;
if max(transmission_vec) == 100
    od_vec = log10(100./transmission_vec);
elseif max(transmission_vec) == 1
    od_vec = log10(100./(transmission_vec.*100));
else
    error("Transmission is expected to be 100 or 1!")
end
end


