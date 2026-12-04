### Downlink Budget (Ka-band, 26 GHz, 300 Mbps)

Item	                    Value	                    Source / Calculation
Satellite EIRP	            +33.47 dBW	            20 W HPA (13.0 dBW) + satellite antenna gain (20.5 dBi)
Free Space Path Loss	    −185.92 dB	            1,815.6 km worst-case slant range at 26 GHz
Atmospheric & Rain Loss	    −7.50 dB	            1.5 dB atmospheric absorption +6.0 dB heavy rain allowance for 99.5% availability
Pointing Loss	            −0.50 dB	            Ground station tracking error allowance
Terminal G/T	            +35.07 dB/K	            3.8 m dish (58.1 dBi) and T_sys = 200 K
Boltzmann Term	            +228.60 dB	            -10log(k)
C/N₀ Achieved	            103.22 dB-Hz	        Running sum of above
Data Rate Term	            −84.77 dB	            10log(300 x 10^6 bps)
Eb/N₀ Achieved	            38.45 dB	            C/N_0 - 10log(R_b)
Eb/N₀ Required	            6.50 dB	                DVB-S2 (QPSK, modern FEC) threshold
Link Margin	                +11.95 dB	            

### Uplink Budget (Ka-band, 28 GHz, 2 Mbps)

Item	                    Value	                    Source / Calculation
Satellite EIRP	            +75.71 dBW	            50 W HPA (17.0 dBW) + 3.8 m dish (58.7 dBi)
Free Space Path Loss	    −186.57 dB	            1,815.6 km worst-case slant range at 28 GHz
Atmospheric & Rain Loss	    −8.50 dB	            1.5 dB atmospheric absorption +7.0 dB heavy rain allowance for 99.5% availability
Pointing Loss	            −0.50 dB	            Ground station tracking error allowance
Terminal G/T	            -5.66 dB/K	            Satellite antenna gain (20.5 dBi) and T_sys = 350 K
Boltzmann Term	            +228.60 dB	            -10log(k)
C/N₀ Achieved	            104.41 dB-Hz	        Running sum of above
Data Rate Term	            −63.01 dB	            10log(2 x 10^6 bps)
Eb/N₀ Achieved	            61.40 dB	            C/N_0 - 10log(R_b)
Eb/N₀ Required	            6.50 dB	                DVB-S2 (QPSK, modern FEC) threshold
Link Margin	                +34.90 dB	            


### End to End: Combining the Two Links

Uplink C/N = C/N_0 − 10log(Bandwidth). Assuming Bandwidth ≈ R_b
​--> Uplink C/N ≈ 41.40 dB.
Downlink C/N ≈ 18.45 dB.
1/((C/N)_total) = 1/(C/N)_uplink +1/(C/N)_downlink.
End-to-end C/N = 18.43 dB
Because the uplink C/N (41.40 dB) is massively higher than the downlink C/N (18.45 dB), the uplink noise contribution is negligible. The final end-to-end quality is almost entirely dictated by the downlink bottleneck.