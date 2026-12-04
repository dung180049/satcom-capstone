CN_up_dB = 15; CN_dn_dB = 13.6;
CN_up = 10^(CN_up_dB/10); CN_dn = 10^(CN_dn_dB/10);
CN_total = 1/(1/CN_up + 1/CN_dn);
fprintf('End-to-end C/N = %.2f dB\n', 10*log10(CN_total));