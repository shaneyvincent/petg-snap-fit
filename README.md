# PETG snap-fit study

An AI-assisted locket prototype isolates the clasp so three receiver fits can be compared before printing the case.

![Snap geometry](Snap-Fit.png)

The 5 mm head passes through split jaws that close around a 3.72 mm neck. The five-part trial was estimated at 3.18 g of PETG versus 19.42 g for the case plate. Open Snap.scad in OpenSCAD to inspect the geometry. Compare retention, opening force and visible stress with the same stud for each trial. Physical fit remains unconfirmed.


## V8 · Separating the hinge from the closure

The later design uses a metal ring on the left to join the tray and lid. A split peg on the right seats in a blind pocket. The CAD section shows about 0.25 mm of engagement on each side. The [OpenSCAD source](Snap.scad) is the earlier V6 experiment.

![V8 split peg and pocket cross section](V8-closure.png)

### Moving details

A 4.30 mm shaft sits in a 4.84 mm bore, leaving 0.54 mm of diametral clearance. The retaining head is designed to expand to 5.48 mm behind the inner wall. The next physical checks are rotation after assembly, retention and wear after repeated opening.

![V8 shaft and collar sections](V8-mechanism.png)
