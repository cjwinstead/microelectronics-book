* 2.8V regulator circuit

* Generic diode model:
.model diode d(Is=2.0298e-15, n=1)

* The input is a 120Hz sine wave with a 10V offset.
* The supply ripple amplitude is 0.5V
Vin 1 0 SIN(10 0.5 120)

* Regulator circuit
* The output is at node 2
R1 1 2 7.2k
D1 2 3 diode
D2 3 4 diode
D3 4 5 diode
D4 5 0 diode

* Transient simulation:
.tran .1m 0.02

.end

