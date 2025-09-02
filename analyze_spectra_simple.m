fig_path = '/Users/jp3025/Library/CloudStorage/GoogleDrive-jp3025@princeton.edu/My Drive/Mesomapping_project/light_spectra/Figure'; 
spectra_path = '/Users/jp3025/Library/CloudStorage/GoogleDrive-jp3025@princeton.edu/My Drive/Mesomapping_project/light_spectra'; 

load(fullfile(spectra_path, 'spectra_ex_em'), 'egfp*', 'jrgeco1a*', 'ex*', 'em*', 'dich*', 'led*')

%clearvars dich_560* egfp_em530 emfilt_green_530 emfilt_red_629 exfilt_blue_473 exfilt_blue_480 exfilt_yellow_578; 

list_vars = who;

limits = [250 1650]; % spectra limits 
xq = limits(1):0.25:limits(2); 

for j = 1:length(list_vars)
    eval(['var = ', char(list_vars(j)), ';']);    
    % Resample ex_tr
    if isfield(var, 'ex_tr') && ~istable(var.ex_tr) && size(var.ex_tr, 2) == 2 &&  size(var.ex_tr, 1) > 2
        interp_spectra_ex_tr = interp_spectra(var.ex_tr, xq); 
        eval([[char(list_vars(j)), '.ex_tr_resamp'], '= interp_spectra_ex_tr', ';']);
    end

    % Resample ex_sat_tr
    if isfield(var, 'ex_sat_tr') && ~istable(var.ex_sat_tr) && size(var.ex_sat_tr, 2) == 2 &&  size(var.ex_sat_tr, 1) > 2
        interp_spectra_ex_sat_tr = interp_spectra(var.ex_sat_tr, xq); 
        eval([[char(list_vars(j)), '.ex_sat_tr_resamp'], '= interp_spectra_ex_sat_tr', ';']);
    end

    % Resample em_tr
    if isfield(var, 'em_tr') && ~istable(var.em_tr) && size(var.em_tr, 2) == 2 &&  size(var.em_tr, 1) > 2
        interp_spectra_em_tr = interp_spectra(var.em_tr, xq); 
        eval([[char(list_vars(j)), '.em_tr_resamp'], '= interp_spectra_em_tr', ';']);
    end

    % Resample em_sat_tr
    if isfield(var, 'em_sat_tr') && ~istable(var.em_sat_tr) && size(var.em_sat_tr, 2) == 2 &&  size(var.em_sat_tr, 1) > 2
        interp_spectra_em_sat_tr = interp_spectra(var.em_sat_tr, xq); 
        eval([[char(list_vars(j)), '.em_sat_tr_resamp'], '= interp_spectra_em_sat_tr', ';']);
    end

    % Resample ex_od
    if isfield(var, 'ex_od') && ~istable(var.ex_od) && size(var.ex_od, 2) == 2 &&  size(var.ex_od, 1) > 2
        interp_spectra_ex_od = interp_spectra(var.ex_od, xq); 
        eval([[char(list_vars(j)), '.ex_od_resamp'], '= interp_spectra_ex_od', ';']);
    end

    % Resample ex_sat_od
    if isfield(var, 'ex_sat_od') && ~istable(var.ex_sat_od) && size(var.ex_sat_od, 2) == 2 &&  size(var.ex_sat_od, 1) > 2
        interp_spectra_ex_sat_od = interp_spectra(var.ex_sat_od, xq); 
        eval([[char(list_vars(j)), '.ex_sat_od_resamp'], '= interp_spectra_ex_sat_od', ';']);
    end

    % Resample em_od
    if isfield(var, 'em_od') && ~istable(var.em_od) && size(var.em_od, 2) == 2 &&  size(var.em_od, 1) > 2
        interp_spectra_em_od = interp_spectra(var.em_od, xq); 
        eval([[char(list_vars(j)), '.em_od_resamp'], '= interp_spectra_em_od', ';']);
    end

    % Resample em_sat_od
    if isfield(var, 'em_sat_od') && ~istable(var.em_sat_od) && size(var.em_sat_od, 2) == 2 &&  size(var.em_sat_od, 1) > 2
        interp_spectra_em_sat_od = interp_spectra(var.em_sat_od, xq); 
        eval([[char(list_vars(j)), '.em_sat_od_resamp'], '= interp_spectra_em_sat_od', ';']);
    end
    % Resample transmission
    if isfield(var, 'tr') && ~istable(var.tr) && size(var.tr, 2) == 2 &&  size(var.tr, 1) > 2
        interp_spectra_tr = interp_spectra(var.tr, xq); 
        eval([[char(list_vars(j)), '.tr_resamp'], '= interp_spectra_tr', ';']);
    end

    % Resample OD
    if isfield(var, 'od') && ~istable(var.od) && size(var.od, 2) == 2 &&  size(var.od, 1) > 2
        interp_spectra_od = interp_spectra(var.od, xq); 
        eval([[char(list_vars(j)), '.od_resamp'], '= interp_spectra_od', ';']);
    end
    
    % Resample LED power
    if isfield(var, 'power') && isfield(var, 'tr_resamp')
        eval([[char(list_vars(j)), '.power_resamp'], '= [transpose(xq), power_AUC(interp_spectra_tr(:, 2), var.power)];']);
    end
    clearvars var
end

%save(fullfile('/Users/jp3025/Library/CloudStorage/GoogleDrive-jp3025@princeton.edu/My Drive/Mesomapping_project/light_spectra',  'spectra_ex_em_simple'), 'egfp*', 'jrgeco1a*', 'ex*', 'em*', 'dich*', 'led*')

%% Prepare Dichroic
% FF506-Di03-25x36
dich506_pass = dich_506.tr_resamp(:, 2)./max(dich_506.tr_resamp(:, 2)); 
dich506_reflect = abs(dich506_pass-max(dich506_pass)); 
figure(3); hold on; 
plot(dich_506.tr_resamp(:, 1), dich506_pass); grid on;  
plot(dich_506.tr_resamp(:, 1), dich506_reflect); grid on; 
hold off; 

% FF580-FDi01-50x70
dich580_pass = dich_580.tr_resamp(:, 2)./max(dich_580.tr_resamp(:, 2)); 
dich580_reflect = abs(dich580_pass-max(dich580_pass)); 
figure(30); hold on; 
plot(dich_580.tr_resamp(:, 1), dich580_pass); grid on;  
plot(dich_580.tr_resamp(:, 1), dich580_reflect); grid on; 
hold off; 

% FF560-FDi01-50x70
dich560_pass = dich_560.tr_resamp(:, 2)./max(dich_560.tr_resamp(:, 2)); 
dich560_reflect = abs(dich560_pass-max(dich560_pass)); 
figure(31); hold on; 
plot(dich_560.tr_resamp(:, 1), dich560_pass); grid on;  
plot(dich_560.tr_resamp(:, 1), dich560_reflect); grid on; 
hold off; 

% Alluxa 560 ULTRA Longpass dichroic beamsplitter
dich560a_pass = dich_560a.tr_resamp(:, 2)./max(dich_560a.tr_resamp(:, 2)); 
dich560a_reflect = abs(dich560a_pass-max(dich560a_pass)); 
figure(32); hold on; 
plot(dich_560a.tr_resamp(:, 1), dich560a_pass); grid on;  
plot(dich_560a.tr_resamp(:, 1), dich560a_reflect); grid on; 
hold off;

% FF538-FDi01-50x70
dich538_pass = dich_538.tr_resamp(:, 2)./max(dich_538.tr_resamp(:, 2)); 
dich538_reflect = abs(dich538_pass-max(dich538_pass)); 
figure(33); hold on; 
plot(dich_538.tr_resamp(:, 1), dich538_pass); grid on;  
plot(dich_538.tr_resamp(:, 1), dich538_reflect); grid on; 
hold off;

% Alluxa 537 ULTRA Longpass dichroic beamsplitter
dich537a_pass = dich_537a.tr_resamp(:, 2)./max(dich_537a.tr_resamp(:, 2)); 
dich537a_reflect = abs(dich537a_pass-max(dich537a_pass)); 
figure(34); hold on; 
plot(dich_537a.tr_resamp(:, 1), dich537a_pass); grid on;  
plot(dich_537a.tr_resamp(:, 1), dich537a_reflect); grid on; 
hold off;

%% Filtered LED power out & Excitation filter l470_ex473, l470_ex480
[l470_ex466.power_out, l470_ex466.spectra] = led_power_eval(led_blue_470.power_resamp(:, 2),  exfilt_blue_466.tr_resamp(:, 2)); 
[l470_ex473.power_out, l470_ex473.spectra] = led_power_eval(led_blue_470.power_resamp(:, 2),  exfilt_blue_473.tr_resamp(:, 2)); 

figure(300); hold on; 
title('l470_ex466', 'Interpreter', 'none')
plot(led_blue_470.power_resamp(:, 1), l470_ex466.spectra, 'Color', [30 144 255]./255, 'LineWidth', 2, 'LineStyle', '-')
plot(egfp.ex_tr_resamp(:, 1), egfp.ex_tr_resamp(:, 2)./max(egfp.ex_tr_resamp(:, 2)).*max(l470_ex466.spectra), 'Color', [30 144 255]./255, 'LineWidth', 2, 'LineStyle', '--')
xlim([300, 1000])
ylim([0, 7])
%ylim([0, 2e-6])
set(gca, 'TickDir', 'out')
legend(strcat('l470_ex466_', num2str(round(l470_ex466.power_out)), 'mW'),..., 
    'eGFP_ex', 'Interpreter', 'none', 'FontSize', 14);
hold off; 
%print(fullfile(fig_path, 'Filtered_LED_power_out_Blue_egfp'), '-vector', '-dpdf')

%% Filtered LED power out & Excitation filter l554_ex556, l565_ex556, l554_ex578, l565_ex578
%[l554_ex556.power_out, l554_ex556.spectra] = led_power_eval(led_mint_554.power_resamp(:, 2),  exfilt_yellow_556.tr_resamp(:, 2)); % Mint
%[l590_ex556.power_out, l590_ex556.spectra] = led_power_eval(led_yellow_595.power_resamp(:, 2), exfilt_yellow_556.tr_resamp(:, 2)); % Yellow (doesn't work!)
% LED565, EX556
[l565_ex556.power_out, l565_ex556.spectra] = led_power_eval(led_lime_565.power_resamp(:, 2),  exfilt_yellow_556.tr_resamp(:, 2)); % Lime

% LED565, EX556, Dichroic580 (reflection)
[l565_ex556_dich580.power_out, l565_ex556_dich580.spectra] = led_power_eval_filters( ...
    led_lime_565.power_resamp(:, 2),  [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect]); % Lime reflected through dich_580 reflection
% LED565, EX556, Dichroic580 (reflection), Dichroic 560 Semrock (pass)
[l565_ex556_dich580_dich560.power_out, l565_ex556_dich580_dich560.spectra] = led_power_eval_filters( ...
    led_lime_565.power_resamp(:, 2),  [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect, dich560_pass]); % Lime reflected through dich_580 reflection
% LED565, EX556, Dichroic580 (reflection), Dichroic 560 Alluxa (pass)
[l565_ex556_dich580_dich560a.power_out, l565_ex556_dich580_dich560a.spectra] = led_power_eval_filters( ...
    led_lime_565.power_resamp(:, 2),  [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect, dich560a_pass]); % Lime reflected through dich_580 reflection
% LED565, EX556, Dichroic580 (reflection), Dichroic 538 Semrock (pass)
[l565_ex556_dich580_dich538.power_out, l565_ex556_dich580_dich538.spectra] = led_power_eval_filters( ...
    led_lime_565.power_resamp(:, 2),  [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect, dich538_pass]); % Lime reflected through dich_580 reflection
% LED565, EX556, Dichroic580 (reflection), Dichroic 537 Alluxa (pass)
[l565_ex556_dich580_dich537a.power_out, l565_ex556_dich580_dich537a.spectra] = led_power_eval_filters( ...
    led_lime_565.power_resamp(:, 2),  [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect, dich537a_pass]); % Lime reflected through dich_580 reflection
% LED565, EX556, Dichroic506 (pass): Illumination path
[l565_ex556_dich506.power_out, l565_ex556_dich506.spectra] = led_power_eval_filters( ...
    led_lime_565.power_resamp(:, 2),  [exfilt_yellow_556.tr_resamp(:, 2), dich506_pass]);

% LED470, EX466, Dichroic506 (reflection): Illumination path
[l470_ex473_dich506.power_out, l470_ex473_dich506.spectra] = led_power_eval_filters( ...
    led_blue_470.power_resamp(:, 2),  [exfilt_blue_473.tr_resamp(:, 2), dich506_reflect]);

figure(301); hold on; 
%title('l554_ex556 vs l565_ex556', 'Interpreter', 'none')
plot(led_lime_565.power_resamp(:, 1), l565_ex556.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 0.5)
%plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', '--',  'LineWidth', 0.75)
%plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580_dich560.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', '--',  'LineWidth', 1)
%plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580_dich560a.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', ':',  'LineWidth', 1.5)
plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580_dich538.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', '--',  'LineWidth', 2)
plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580_dich537a.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', ':',  'LineWidth', 2.5)
plot(jrgeco1a.ex_sat_tr_resamp(:, 1), jrgeco1a.ex_sat_tr_resamp(:, 2)./max(jrgeco1a.ex_sat_tr_resamp(:, 2)).*max(l565_ex556.spectra), 'Color', [255, 223, 0]./255, 'LineWidth', 0.5)
xlim([350, 700])
%ylim([0, 1e-7])
grid on
set(gca, 'TickDir', 'out')
legend(strcat('l565_ex556_', num2str(round(l565_ex556_dich580_dich538.power_out)), 'mW'), ...
    strcat('l565_ex556_dich580_dich538_', num2str(round(l565_ex556_dich580_dich538.power_out)), 'mW'), ...
    strcat('l565_ex556_dich580_dich537a_', num2str(round(l565_ex556_dich580_dich537a.power_out)), 'mW'), ...
    'jrgeco1a_ex_sat_tr', ...
    'Interpreter', 'none', 'FontSize', 14, 'location', 'southeast')
hold off; 
print(fullfile(fig_path, 'Filtered_LED_power_out_lime565_3THT_configuration'), '-vector', '-dpdf')

% illumination lime 565 through dich 506 pass
figure(302); hold on;   
plot(led_lime_565.power_resamp(:, 1), l565_ex556.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 2, 'LineStyle', '--')
plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich506.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 2)
xlim([400, 700])
%ylim([0, 1e-7])
grid on
set(gca, 'TickDir', 'out')
legend(strcat('l565_ex556_', num2str(round(l565_ex556.power_out)), 'mW'), ...
    strcat('l565_ex556_dich506 (pass)_', num2str(round(l565_ex556_dich506.power_out)), 'mW'), ...
    'Interpreter', 'none', 'FontSize', 14, 'location', 'southeast')
hold off; 
print(fullfile(fig_path, 'SideIllum_LED_power_out_lime565_ex556_dich506'), '-vector', '-dpdf')

% illumination blue 470 reflected by dich 506
figure(303); hold on;   
plot(led_blue_470.power_resamp(:, 1), l470_ex473.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 2, 'LineStyle', '--')
plot(led_blue_470.power_resamp(:, 1), l470_ex473_dich506.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 2)
xlim([400, 700])
%ylim([0, 1e-7])
grid on
set(gca, 'TickDir', 'out')
legend(strcat('l470_ex473_', num2str(round(l470_ex473.power_out)), 'mW'), ...
    strcat('l470_ex473_dich506 (pass)_', num2str(round(l470_ex473_dich506.power_out)), 'mW'), ...
    'Interpreter', 'none', 'FontSize', 14, 'location', 'southeast')
hold off; 
print(fullfile(fig_path, 'SideIllum_LED_power_out_blue470_ex473_dich506'), '-vector', '-dpdf')

%% LED artifacts Lime LED on green CMOS
% LED565, EX556, dich580 reflect, dich538 pass, em525
[l565_ex556_dich580r_dich538p_em525.power_out, l565_ex556_dich580r_dich538p_em525.spectra] = led_power_eval_filters(led_lime_565.power_resamp(:, 2), ...
                                                [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect, dich538_pass, emfilt_green_525.tr_resamp(:, 2)]); % Lime LED on green CMOS
% LED565, EX556, dich580 reflect, dich537a pass, em525
[l565_ex556_dich580r_dich537p_em525.power_out, l565_ex556_dich580r_dich537p_em525.spectra] = led_power_eval_filters(led_lime_565.power_resamp(:, 2), ...
                                                [exfilt_yellow_556.tr_resamp(:, 2), dich580_reflect, dich537a_pass, emfilt_green_525.tr_resamp(:, 2)]); % Lime LED on green CMOS

figure(701); hold on;
plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580r_dich538p_em525.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 1, 'LineStyle', '--')
plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580r_dich537p_em525.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 1, 'LineStyle', ':')
plot(led_lime_565.power_resamp(:, 1), l565_ex556_dich580_dich537a.spectra, 'Color', [255, 223, 0]./255,  'LineWidth', 0.5)
plot(led_lime_565.power_resamp(:, 1), emfilt_green_525.tr_resamp(:, 2), 'Color', [0, 1, 0], 'LineWidth', 0.5)
xlim([300, 800])
grid on
set(gca, 'TickDir', 'out')
legend('l565_ex556_dich580r_dich538p_em525', ...
    'l565_ex556_dich580r_dich537p_em525', ...
    'l565_ex556_dich580_dich537a', ...
    ' emfilt_green_525_tr', ...
    'Interpreter', 'none', 'FontSize', 14, 'location', 'southeast')
print(fullfile(fig_path, 'Lime_LED_artifact_on_Green_CMOS_3THT_configuration'), '-vector', '-dpdf')

%% Filtered Emission
% egfp filtered transmission (Green filtered emission)
[egfp_em525.emit_sum, egfp_em525.emit_spectra] = filtered_emission_eval(egfp.em_tr_resamp(:, 2), emfilt_green_525.tr_resamp(:, 2), dich580_reflect); 
[egfp_em525_dich537a.emit_sum, egfp_em525_dich537a.emit_spectra] = filtered_emission_eval_filters(egfp.em_tr_resamp(:, 2), ...
    [emfilt_green_525.tr_resamp(:, 2), dich537a_reflect]); 
[egfp_em525_dich538.emit_sum, egfp_em525_dich538.emit_spectra] = filtered_emission_eval_filters(egfp.em_tr_resamp(:, 2), ...
    [emfilt_green_525.tr_resamp(:, 2), dich538_reflect]); 

figure(303); hold on; 
title('egfp_em525', 'Interpreter', 'none')
plot(emfilt_green_525.tr_resamp(:, 1), egfp_em525.emit_spectra, 'Color', [0, 255, 0]./255, 'LineStyle', ':',  'LineWidth', 2)
plot(emfilt_green_525.tr_resamp(:, 1), egfp_em525_dich537a.emit_spectra, 'Color', [0, 255, 0]./255, 'LineStyle', '--',  'LineWidth', 2)
plot(emfilt_green_525.tr_resamp(:, 1), egfp_em525_dich538.emit_spectra, 'Color', [0, 255, 0]./255, 'LineStyle', '--',  'LineWidth', 3)
plot(egfp.em_tr_resamp(:, 1), egfp.em_tr_resamp(:, 2)./max(egfp.em_tr_resamp(:, 2)).*max(egfp_em525.emit_spectra), 'Color', [0, 255, 0]./255, 'LineWidth', 2, 'LineStyle', '--')
xlim([400, 700])
ylim([0, 100])
grid on; 
set(gca, 'TickDir', 'out')
legend('egfp_em525-45', 'egfp_em525-45_dich537a', 'egfp_em525-45_dich538', 'egfp_Em', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
print(fullfile(fig_path, 'Filtered_Emission_egfp_3THT_configure'), '-vector', '-dpdf')

% jrgeco1a filtered transmission (Red filtered emission)
[jrgeco1a_em630_dich580.emit_sum, jrgeco1a_em630_dich580.emit_spectra] = filtered_emission_eval_filters(jrgeco1a.em_sat_tr_resamp(:, 2), ...
    [emfilt_red_630.tr_resamp(:, 2), dich580_pass]); 
[jrgeco1a_em630_dich537a_dich580.emit_sum, jrgeco1a_em630_dich537a_dich580.emit_spectra] = filtered_emission_eval_filters(jrgeco1a.em_sat_tr_resamp(:, 2), ...
    [emfilt_red_630.tr_resamp(:, 2), dich537a_pass, dich580_pass]);
[jrgeco1a_em630_dich538_dich580.emit_sum, jrgeco1a_em630_dich538_dich580.emit_spectra] = filtered_emission_eval_filters(jrgeco1a.em_sat_tr_resamp(:, 2), ...
    [emfilt_red_630.tr_resamp(:, 2), dich538_pass, dich580_pass]); 

figure(304); hold on; 
title('jrgeco1a_em630_dich580', 'Interpreter', 'none')
plot(emfilt_red_630.tr_resamp(:, 1), jrgeco1a_em630_dich580.emit_spectra, 'Color', [255, 0, 0]./255, 'LineStyle', '-',  'LineWidth', 0.5)
plot(emfilt_red_630.tr_resamp(:, 1), jrgeco1a_em630_dich537a_dich580.emit_spectra, 'Color', [255, 0, 0]./255, 'LineStyle', ':',  'LineWidth', 1)
plot(emfilt_red_630.tr_resamp(:, 1), jrgeco1a_em630_dich538_dich580.emit_spectra, 'Color', [255, 0, 0]./255, 'LineStyle', '--',  'LineWidth', 1.5)
plot(jrgeco1a.em_sat_tr_resamp(:, 1), jrgeco1a.em_sat_tr_resamp(:, 2)./max(jrgeco1a.em_sat_tr_resamp(:, 2)).*max(jrgeco1a_em630.emit_spectra), 'Color', [255, 0, 0]./255, 'LineWidth', 2, 'LineStyle', '--')
xlim([300, 900])
ylim([0, 100])
grid on
%ylim([0, 100])
set(gca, 'TickDir', 'out')
legend('jrgeco1a_em630_dich580', 'jrgeco1a_em630_dich537a_dich580', 'jrgeco1a_em630_dich538_dich580', 'jrgeco1a_em_sat_tr', ...
    'Interpreter', 'none', 'FontSize', 14, 'location', 'southeast')
hold off; 
print(fullfile(fig_path, 'Filtered_Emission_jrgeco1a_3THT_configure'), '-vector', '-dpdf')

%% Filtered Illumination on CMOS
% Filtered Blue Illumination on Green Channel with em525
[l470_ex466_dich580_em525.power_out, l470_ex466_dich580_em525.spectra] = filtered_illum_on_cams_eval(led_blue_470.power_resamp(:, 2), exfilt_blue_466.tr_resamp(:, 2), ...
                                                                                                               emfilt_green_525.tr_resamp(:, 2), dich580_reflect); 
figure(305); hold on; 
title('Filtered Illumination on Green Channel l470_ex466_dich580_em525', 'Interpreter', 'none')
plot(emfilt_green_525.tr_resamp(:, 1), l470_ex466_dich580_em525.spectra, 'Color', [30, 144, 255]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
ylim([0, 1e-6])
set(gca, 'TickDir', 'out')
legend('l470_ex466_dich580_em525', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Illumination_On_GreenChannel_l466_ex466_dich580_em525'), '-vector', '-dpdf')

% Filtered Yellow Illumination on Green Channel
[l565_ex556_dich560_em530.power_out, l565_ex556_dich560_em530.spectra] = filtered_illum_on_cams_eval(led_lime_565.power_resamp(:, 2), exfilt_yellow_556.tr_resamp(:, 2), ...
                                                                                                               emfilt_green_530.tr_resamp(:, 2), dich580_reflect); 
figure(306); hold on; 
title('Filtered Yellow Illumination on Green Channel l565_ex556_dich560_em530', 'Interpreter', 'none')
plot(emfilt_green_530.tr_resamp(:, 1), l565_ex556_dich560_em530.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
%ylim([0, 1])
set(gca, 'TickDir', 'out')
legend('l565_ex556_dich560_em530', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Yellow_Illumination_On_GreenChannel_l565_ex556_dich560_em530'), '-vector', '-dpdf')

% Filtered Yellow Illumination on Red Channel (em630)
[l565_ex556_dich560_em630.power_out, l565_ex556_dich560_em630.spectra] = filtered_illum_on_cams_eval(led_lime_565.power_resamp(:, 2), exfilt_yellow_556.tr_resamp(:, 2), ...
                                                                                                               emfilt_red_630.tr_resamp(:, 2), dich560_pass); 
% Filtered Yellow Illumination on Red Channel (em630)
[l565_ex556_dich560_em630.power_out_norm, l565_ex556_dich560_em630.spectra_norm] = filtered_illum_on_cams_eval_power_norm(led_lime_565.power_resamp(:, 2), exfilt_yellow_556.tr_resamp(:, 2), ...
                                                                                                               emfilt_red_630.tr_resamp(:, 2), dich560_pass); 

figure(307); hold on; 
title('Filtered Yellow Illumination on Red Channel l565_ex556_dich560_em630', 'Interpreter', 'none')
plot(emfilt_red_630.tr_resamp(:, 1), l565_ex556_dich560_em630.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
ylim([0, 3*1e-7])
set(gca, 'TickDir', 'out')
legend('l565_ex556_dich560_em630', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Yellow_Illumination_On_RedChannel_l565_ex556_dich560_em630'), '-vector', '-dpdf')

figure(3071); hold on; 
title('Filtered Yellow Illumination on Red Channel l565_ex556_dich560_em630', 'Interpreter', 'none')
plot(emfilt_red_630.tr_resamp(:, 1),  transmission_to_optical_density(l565_ex556_dich560_em630.spectra_norm), 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
set(gca, 'YDir','reverse')
%ylim([0, 3*1e-7])
set(gca, 'TickDir', 'out')
legend('l565_ex556_dich560_em630', 'Interpreter', 'none', 'FontSize', 14)
hold off; 

% Filtered Yellow Illumination on Red Channel (em629)
[l565_ex556_dich560_em629.power_out, l565_ex556_dich560_em629.spectra] = filtered_illum_on_cams_eval(led_lime_565.power_resamp(:, 2), exfilt_yellow_556.tr_resamp(:, 2), ...
                                                                                                               emfilt_red_629.tr_resamp(:, 2), dich560_pass); 
figure(308); hold on; 
title('Filtered Yellow Illumination on Red Channel l565_ex556_dich560_em629', 'Interpreter', 'none')
plot(emfilt_red_630.tr_resamp(:, 1), l565_ex556_dich560_em629.spectra, 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
ylim([0, 3*1e-7])
set(gca, 'TickDir', 'out')
legend('l565_ex556_dich560_em629', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Yellow_Illumination_On_RedChannel_l565_ex556_dich560_em629'), '-vector', '-dpdf')

%% Filtered Signal and Illumination on Red/Green Channel
% Green channel (em530) without normalization 
figure(309); hold on; 
title('Filtered Signal (eGFP) & Blue Illumination on Green Channel l470_ex473_dich560_em530', 'Interpreter', 'none')
plot(emfilt_green_530.tr_resamp(:, 1), egfp_em530.emit_spectra./max(egfp_em530.emit_spectra), 'Color', [0, 255, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
plot(emfilt_green_530.tr_resamp(:, 1), l470_ex473_dich560_em530.spectra,...
    'Color', [30, 144, 255]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
ylim([0, 1])
set(gca, 'TickDir', 'out')
legend('egfp_em530', 'filtered_blue_light', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Signal_egfp_Blue_Illumination_on_Green_Channel_em530'), '-vector', '-dpdf')
ylim([0, 2*1e-6])
%print(fullfile(fig_path, 'Filtered_Signal_egfp_Blue_Illumination_on_Green_Channel_yscaled_em530'), '-vector', '-dpdf')

% Green channel (em530) with normalization 
figure(3091); hold on; 
title('Filtered Signal (eGFP) & Blue Illumination on Green Channel l470_ex473_dich560_em530', 'Interpreter', 'none')
plot(emfilt_green_530.tr_resamp(:, 1), egfp_em530.emit_spectra./max(egfp_em530.emit_spectra), 'Color', [0, 255, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
plot(emfilt_green_530.tr_resamp(:, 1), l470_ex473_dich560_em530.spectra./max(l470_ex473_dich560_em530.spectra),...
    'Color', [30, 144, 255]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
ylim([0, 1])
set(gca, 'TickDir', 'out')
legend('egfp_em530', 'filtered_blue_light', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Signal_egfp_Blue_Illumination_on_Green_Channel_em530_norm'), '-vector', '-dpdf')
ylim([0, 3*1e-3])
%print(fullfile(fig_path, 'Filtered_Signal_egfp_Blue_Illumination_on_Green_Channel_yscaled_em530_norm'), '-vector', '-dpdf')

% Red channel
figure(310); hold on; 
title('Filtered Signal (jrgeco1a) & Yellow Illumination on Red Channel l565_ex556_dich560_em629', 'Interpreter', 'none')
plot(emfilt_red_630.tr_resamp(:, 1), jrgeco1a_em630.emit_spectra./max(jrgeco1a_em630.emit_spectra), 'Color', [255, 0, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
plot(emfilt_red_629.tr_resamp(:, 1), jrgeco1a_em629.emit_spectra./max(jrgeco1a_em629.emit_spectra), 'Color', [255, 0, 0]./255, 'LineStyle', ':',  'LineWidth', 2)
plot(emfilt_red_630.tr_resamp(:, 1), l565_ex556_dich560_em630.spectra./max(l565_ex556_dich560_em630.spectra), 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2)
xlim([300, 1000])
ylim([0, 1])
set(gca, 'TickDir', 'out')
legend('jrgeco1a_em630', 'jrgeco1a_em629', 'filtered_yellow_light', 'Interpreter', 'none', 'FontSize', 14)
hold off; 
%print(fullfile(fig_path, 'Filtered_Signal_jrgeco1a_Yellow_Illumination_on_Red_Channel'), '-vector', '-dpdf')
ylim([0, 3*1e-3])
%print(fullfile(fig_path, 'Filtered_Signal_jrgeco1a_Yellow_Illumination_on_Red_Channel_yscaled'), '-vector', '-dpdf')

%% SAVE 
save(fullfile('/Users/jp3025/Library/CloudStorage/GoogleDrive-jp3025@princeton.edu/My Drive/Mesomapping_project/light_spectra',  'spectra_analysis'))

%%
% Green LED (M530L4) power % Power should be calculated after interpolation!
figure(102); hold on; 
title("Green LED (530 nm) Spectra (power)")
plot(led_green_530.power_resamp(:,1), led_green_530.power_resamp(:, 2)); 
set(gca, 'Xlim', [300, 900])
set(gca, 'Ylim', [0 3])
set(gca, 'TickDir', 'out')
%print(fullfile(fig_path, 'Green_LED_M530L4_power'), '-vector', '-dpdf')

% Lime LED (M565L3) power % Power should be calculated after interpolation!
figure(103); hold on; 
title("Lime LED (565 nm) Spectra (power)")
plot(led_lime_565.power_resamp(:,1), led_lime_565.power_resamp(:, 2)); 
set(gca, 'Xlim', [300, 900])
set(gca, 'Ylim', [0 3])
set(gca, 'TickDir', 'out')
%print(fullfile(fig_path, 'Lime_LED_M565L3_power'), '-vector', '-dpdf')

% Mint LED (MINTL5) power % Power should be calculated after interpolation!
figure(104); hold on; 
title("Mint LED (554 nm) Spectra (power)")
plot(led_mint_554.power_resamp(:,1), led_mint_554.power_resamp(:, 2)); 
set(gca, 'Xlim', [300, 900])
set(gca, 'Ylim', [0 3])
set(gca, 'TickDir', 'out')
%print(fullfile(fig_path, 'Mint_LED_MINTL5_power'), '-vector', '-dpdf')

% Yellow LED (M590L4) power % Power should be calculated after interpolation!
figure(105); hold on; 
title("Yellow LED (590 nm) Spectra (power)")
plot(led_yellow_590.power_resamp(:,1), led_yellow_590.power_resamp(:, 2)); 
set(gca, 'Xlim', [300, 900])
set(gca, 'Ylim', [0 3])
set(gca, 'TickDir', 'out')
%print(fullfile(fig_path, 'Yellow_LED_M590L4_power'), '-vector', '-dpdf')

% Yellow LED (M595L4) power % Power should be calculated after interpolation!
figure(106); hold on; 
title("Yellow LED (595 nm) Spectra (power)")
plot(led_yellow_595.power_resamp(:,1), led_yellow_595.power_resamp(:, 2)); 
set(gca, 'Xlim', [300, 900])
set(gca, 'Ylim', [0 3])
set(gca, 'TickDir', 'out')
%print(fullfile(fig_path, 'Yellow_LED_M595L4_power'), '-vector', '-dpdf')

% eGFP & LEDs spectra transmission
figure(107); hold on;
title('eGFP & LED spectra (%)')
plot(egfp.ex_tr(:,1), egfp.ex_tr(:,2), 'k', 'LineWidth', 2);
plot(egfp.em_tr(:,1), egfp.em_tr(:,2), 'k:', 'LineWidth', 2);
plot(led_blue_470.tr(:,1), led_blue_470.tr(:,2)); 
plot(led_green_530.tr(:,1), led_green_530.tr(:, 2));
set(gca, 'Xlim', [300, 700])
set(gca, 'Ylim', [0, 100])
set(gca, 'TickDir', 'out')
legend('EGFP EX', 'EGFP EM', 'LED Blue', 'LED Green', 'FontSize', 14)
%print(fullfile(fig_path, 'eGFP_LED_spectra_transmission'), '-vector', '-dpdf')

% eGFP & LEDs spectra od
figure(108); hold on;
title('eGFP & LED spectra (OD)')
plot(egfp.ex_od(:,1), egfp.ex_od(:,2), 'k', 'LineWidth', 2);
plot(egfp.em_od(:,1), egfp.em_od(:,2), 'k:', 'LineWidth', 2);
plot(led_blue_470.od(:,1), led_blue_470.od(:,2)); 
plot(led_green_530.od(:,1), led_green_530.od(:, 2));
set(gca, 'Xlim', [300, 700])
set(gca, 'Ylim', [0, 4])
set(gca, 'TickDir', 'out')
set(gca, 'YDir','reverse')
legend('EGFP EX', 'EGFP EM', 'LED Blue', 'LED Green', 'FontSize', 14)
%print(fullfile(fig_path, 'eGFP_LED_spectra_od'), '-vector', '-dpdf')

% blue and green LEDs spectra resampled power
figure(109); hold on;
title('eGFP & LED spectra (power)')
plot(led_blue_470.power_resamp(:,1), led_blue_470.power_resamp(:,2)); 
plot(led_green_530.power_resamp(:,1), led_green_530.power_resamp(:, 2));
set(gca, 'Xlim', [300, 700])
set(gca, 'Ylim', [0, 7])
set(gca, 'TickDir', 'out')
legend('LED Blue', 'LED Green', 'FontSize', 14)
%print(fullfile(fig_path, 'blue_green_LED_spectra_power'), '-vector', '-dpdf')


% plot jrgeco1a excitation and emission filter spectra (TR)
figure(120); hold on; 
title('jrgeco1a & filters spectra (%)')
plot(jrgeco1a.ex_sat_tr(:, 1), jrgeco1a.ex_sat_tr(:, 2), 'k', 'LineWidth', 2) % jrgeco1a
plot(jrgeco1a.em_sat_tr(:, 1), jrgeco1a.em_sat_tr(:, 2), 'k:', 'LineWidth', 2) % jrgeco1a
plot(exfilt_yellow_556.tr(:,1), exfilt_yellow_556.tr(:,2), 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2); % 556 yellow ex
plot(exfilt_yellow_578.tr(:,1), exfilt_yellow_578.tr(:,2), 'Color', [255, 223, 0]./255, 'LineStyle', ':',  'LineWidth', 2); % 578 yellow ex
plot(emfilt_red_629.tr(:,1), emfilt_red_629.tr(:,2), 'Color', [237, 28, 36]./255, 'LineStyle', '-',  'LineWidth', 2); % 629 red em
plot(emfilt_red_630.tr(:,1), emfilt_red_630.tr(:,2), 'Color', [237, 28, 36]./255, 'LineStyle', ':',  'LineWidth', 2); % 630 red em
set(gca, 'TickDir', 'out')
xlim([300 1000])
ylim([0 100])
legend('jrgeco1a EX', 'jrgeco1a EM', 'Ex556', 'Ex578', 'Em629', 'Em630', 'FontSize', 14)
% print(fullfile(fig_path, 'jrgeco1a_excitation_emission_spectra_tr'), '-vector', '-dpdf')

% plot jrgeco1a excitation and emission filter spectra (OD)
figure(121); hold on; 
title('jrgeco1a & filters spectra (OD)')
plot(jrgeco1a.ex_sat_od(:, 1), jrgeco1a.ex_sat_od(:, 2), 'k', 'LineWidth', 2) % jrgeco1a
plot(jrgeco1a.em_sat_od(:, 1), jrgeco1a.em_sat_od(:, 2), 'k:', 'LineWidth', 2) % jrgeco1a
plot(exfilt_yellow_556.od(:,1), exfilt_yellow_556.od(:,2), 'Color', [255, 223, 0]./255, 'LineStyle', '-',  'LineWidth', 2); % 556 yellow ex
plot(exfilt_yellow_578.od(:,1), exfilt_yellow_578.od(:,2), 'Color', [255, 223, 0]./255, 'LineStyle', ':',  'LineWidth', 2); % 578 yellow ex
plot(emfilt_red_629.od(:,1), emfilt_red_629.od(:,2), 'Color', [237, 28, 36]./255, 'LineStyle', '-',  'LineWidth', 2); % 629 red em
plot(emfilt_red_630.od(:,1), emfilt_red_630.od(:,2), 'Color', [237, 28, 36]./255, 'LineStyle', ':',  'LineWidth', 2); % 630 red em
set(gca, 'TickDir', 'out')
set(gca, 'YDir', 'reverse')
xlim([300 1000])
legend('jrgeco1a EX', 'jrgeco1a EM', 'Ex556', 'Ex578', 'Em629', 'Em630', 'FontSize', 14)
% print(fullfile(fig_path, 'jrgeco1a_excitation_emission_spectra_od'), '-vector', '-dpdf')

% jrgeco1a & LEDs spectra transmission
figure(110); hold on;
title('jrgeco1a & LED spectra (%)')
plot(jrgeco1a.ex_sat_tr(:,1), jrgeco1a.ex_sat_tr(:,2), 'k', 'LineWidth', 2);
plot(jrgeco1a.em_sat_tr(:,1), jrgeco1a.em_sat_tr(:,2), 'k:', 'LineWidth', 2);
plot(led_mint_554.tr(:,1), led_mint_554.tr(:,2), 'Color', [140, 198, 63]./255); 
plot(led_lime_565.tr(:,1), led_lime_565.tr(:,2), 'Color', [217, 224, 33]./255); 
plot(led_yellow_590.tr(:,1), led_yellow_590.tr(:,2), 'Color', [255, 223, 0]./255); 
plot(led_yellow_595.tr(:,1), led_yellow_595.tr(:,2), 'Color', [251, 176, 59]./255);
set(gca, 'Xlim', [350, 800])
set(gca, 'Ylim', [0, 100])
set(gca, 'TickDir', 'out')
legend('jrgeco1a saturated EX', 'jrgeco1a saturated EM', ...
    'LED Mint', 'LED Lime', 'LED Yellow (590)', 'LED Yellow (595)', 'FontSize', 14)
print(fullfile(fig_path, 'jrgeco1a_LED_spectra_transmission'), '-vector', '-dpdf')

% jrgeco1a & LEDs spectra OD
figure(111); hold on;
title('jrgeco1a & LED spectra (%)')
plot(jrgeco1a.ex_sat_od(:,1), jrgeco1a.ex_sat_od(:,2), 'k', 'LineWidth', 2);
plot(jrgeco1a.em_sat_od(:,1), jrgeco1a.em_sat_od(:,2), 'k:', 'LineWidth', 2);
plot(led_mint_554.od(:,1), led_mint_554.od(:,2), 'Color', [140, 198, 63]./255); 
plot(led_lime_565.od(:,1), led_lime_565.od(:,2), 'Color', [217, 224, 33]./255); 
plot(led_yellow_590.od(:,1), led_yellow_590.od(:,2), 'Color', [255, 223, 0]./255); 
plot(led_yellow_595.od(:,1), led_yellow_595.od(:,2), 'Color', [251, 176, 59]./255);
set(gca, 'Ydir', 'reverse')
set(gca, 'Xlim', [350, 800])
set(gca, 'Ylim', [0, 7])
set(gca, 'TickDir', 'out')
legend('jrgeco1a saturated EX', 'jrgeco1a saturated EM', ...
    'LED Mint', 'LED Lime', 'LED Yellow (590)', 'LED Yellow (595)', 'FontSize', 14)
print(fullfile(fig_path, 'jrgeco1a_LED_spectra_OD'), '-vector', '-dpdf')

% green, mint, lime, yellow (590), yellow (595) LEDs spectra resampled power
figure(122); hold on;
title('mint, lime, yellow (590), yellow (595) spectra (power)')
plot(led_mint_554.power_resamp(:,1), led_mint_554.power_resamp(:,2), 'Color', [140, 198, 63]./255); 
plot(led_lime_565.power_resamp(:,1), led_lime_565.power_resamp(:,2), 'Color', [217, 224, 33]./255); 
plot(led_yellow_590.power_resamp(:,1), led_yellow_590.power_resamp(:,2), 'Color', [255, 223, 0]./255); 
plot(led_yellow_595.power_resamp(:,1), led_yellow_595.power_resamp(:,2), 'Color', [251, 176, 59]./255);
set(gca, 'Xlim', [350, 800])
set(gca, 'Ylim', [0, 3])
set(gca, 'TickDir', 'out')
legend('mint', 'lime', 'yellow (590)', 'yellow (595)', 'FontSize', 14)
print(fullfile(fig_path, 'green_mint_lime_yellow_590_595_LED_spectra_power'), '-vector', '-dpdf')



