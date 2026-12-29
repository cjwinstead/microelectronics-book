* bridge rectifier circuit

* Generic diode model:
.model diode d(Is=2.0298e-15, n=1)

* The input is a 120Hz sine wave:
Vin inp inn SIN(0 10 120)

* Bridge rectifier:
D1 gnd inp diode
D2 inp out diode
D3 gnd inn diode
D4 inn out diode

* Load resistor:
Rload out gnd 1k

* Transient simulation:
.tran .1m 0.02

.end

