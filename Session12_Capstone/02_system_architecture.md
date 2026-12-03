### Top-Level Architecture Decisions
- Orbit: Sun-Synchronous Orbit (LEO, 550 km, 97.6 deg inclination).
    - Justification: Driven by the EO sensor requirement; an SSO crosses the equator at the same local solar time every orbit, providing consistent illumination and shadows for optical maritime imagery, while the 550 km altitude balances high spatial resolution with manageable aerodynamic drag.

- Frequency band: Ka-band (26 GHz for Earth Exploration Satellite Service).
    - Justification: Driven by the 300 Mbps data rate requirement; Ka-band offers the wide spectrum bandwidth needed for massive data dumps, utilizing DVB-S2 Adaptive Coding and Modulation (ACM) to combat rain fade.

- Multiple access: Single continuous carrier (DVB-S2).
    - Justification: Driven by the single-satellite-to-gateway topology; the satellite dumps data over a dedicated point-to-point link during the pass without needing to multiplex with other transmitting users.

- Network topology: Star (Satellite-to-Gateway).
    - Justification: Driven by the store-and-forward EO architecture; Sat-1 acts as the sole data source routing directly to the central ground processing hub.

- Space segment: Store-and-forward mass memory payload with a steerable high-gain Ka-band horn/dish.
    - Justification: Driven by the intermittent coverage of LEO; imagery must be stored onboard globally and dumped at extreme speeds when the gateway comes into view.

- Ground segment: 3.8 m steerable tracking parabolic dish.
    - Justification: Driven by the LEO orbit and high data rate; requires precise mechanical tracking to follow the fast-moving satellite and a massive G/T ratio to close the 300 Mbps Ka-band link.

### Daily Pass Windows for Sat-1 over Hanoi:

Source                  Target            IntervalNumber    StartTime             EndTime               Duration    StartOrbit    EndOrbit
"Sat-1 (EO Maritime)"    "Hanoi Gateway"        1           01-Oct-2026 03:51:00  01-Oct-2026 03:56:00     300          3             3
"Sat-1 (EO Maritime)"    "Hanoi Gateway"        2           01-Oct-2026 05:27:00  01-Oct-2026 05:29:00     120          4             4
"Sat-1 (EO Maritime)"    "Hanoi Gateway"        3           01-Oct-2026 15:58:00  01-Oct-2026 16:05:00     420         11            11

Coverage over target (24h): 1.18%
Total daily downlink window: 17.0 minutes