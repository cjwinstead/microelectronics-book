* Common-emitter amplifier with four-resistor bias
.model npn1 NPN(IS=1f BF=100 VAF=50)

VCC  vcc 0   DC 5V
vsig sig 0   DC 0 AC 1 SIN(0 5m 10k)

* Bias network:
R1   vcc b   36k
R2   b   0   12k
RC   vcc c   4k
RE   e   0   1k
Q1   c   b   e  npn1

* Coupling and bypass capacitors:
CC1  sig b   10uF
CE   e   0   100uF

.control
* DC operating point:
op
print v(b) v(e) v(c) @q1[ic] @q1[gm] @q1[go]

* Gain with the bypass capacitor:
ac dec 10 10 100Meg
meas ac gain_bypassed find vm(c) at=10k

* Gain without the bypass capacitor:
alter CE=1f
ac dec 10 10 100Meg
meas ac gain_degenerated find vm(c) at=10k
.endc
.end
