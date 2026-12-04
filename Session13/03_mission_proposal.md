# Mission Proposal: Sat-1 Earth Observation Data Downlink

- Mission objective: High-capacity Earth Observation (EO) imagery downlink. Required to offload massive volumes of global maritime surveillance data (SAR/Optical) to the ground.
- Orbit type: Sun-Synchronous Orbit (SSO). Ensures consistent local solar time for reliable optical imaging and passes over polar ground stations.  
- Altitude: 550 km. Balances high spatial resolution for cameras with acceptable aerodynamic drag.  
- Inclination: 97.6 deg. The precise inclination required to maintain a sun-synchronous precession rate at a 550 km altitude.  
- Constellation size: 1 Satellite (Sat-1). A dedicated single-satellite mission targeting a dual-gateway ground network (Svalbard and Hanoi).  
- Frequency band: Ka-band ( 26 GHz down, 28 GHz up). Provides the massive bandwidth required for the 300 Mbps downlink capacity requirement.  
- Multiple access: DVB-S2 (Single continuous carrier per pass). A dedicated store-and-forward architecture requires a direct point-to-point data pipe without multiplexing.  
- Communication objective: 300 Mbps continuous downlink. Required to successfully dump the aggregate 200 Gb/day sensor data during brief 5 - 10 minute passes.  
- Availability target: 99.5\%. Demands strict rain fade margins and Adaptive Coding and Modulation (ACM) to prevent weather from severing the dump.  

### Distance Reality Check: Slant Range Calculation
A satellite at a 550 km altitude is only 550 km  away when directly at zenith (90 deg elevation). To guarantee link closure during the worst-case scenario (when the satellite is low on the horizon as it rises or sets), the link budget must use the true line-of-sight  Slant Range.
*   Using Earth's radius (R_e = 6378 km), Altitude (h = 550 km), and a minimum elevation angle of  10  deg:
*   Worst-case Slant Range: 1,815.6 km.