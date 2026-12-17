// V6 PETG nub-and-hole clasp. Shared model and witness geometry in millimetres.
$fn = 80;
part = "receiver";
hole = 4.68;
latch_axis = 36;
receiver_height = 2.6;
lid_plane = -3.6;

module rounded_link(p0, r0, p1, r1) {
    hull() {
        translate(p0) circle(r=r0);
        translate(p1) circle(r=r1);
    }
}

module snap_root() {
    // Wide solid anchor blended into the existing curved shell.
    offset(r=.65) offset(delta=-.65)
        polygon([[17.6,-6.9],[23.8,-6.9],[28.6,-4.6],
                 [28.6,4.6],[23.8,6.9],[17.6,6.9]]);
}

module upper_finger() {
    union() {
        rounded_link([25.55,3.47],1.35,[29.1,3.35],.84);
        rounded_link([29.1,3.35],.84,[33.2,3.35],.84);
        // A rounded blend spreads bending load out of the bearing opening.
        hull() {
            translate([32.2,3.35]) circle(r=.84);
            intersection() {
                translate([36,0]) circle(r=4.12);
                translate([33.7,1.45]) square([6.6,3.0]);
            }
        }
        intersection() {
            translate([36,0]) circle(r=4.12);
            translate([31.7,.68]) square([9.0,4.5]);
        }
    }
}

module snap_base_rail(bore=4.68) {
    r=bore/2;
    difference() {
        linear_extrude(2.6)
            union() {
                snap_root();
                upper_finger();
                mirror([0,1,0]) upper_finger();
            }
        // Short cylindrical throat, round entry relief and flared exit.
        // The through-hole and through-slots run parallel to print Z.
        // Add .95 mm of travel-axis relief. This follows the hinge arc and
        // clears the wrap corners without loosening the two spring fingers.
        hull() for (x=[35.50,36.45])
            translate([x,0,-.03]) cylinder(h=2.66,r=r);
        hull() for (x=[35.50,36.45])
            translate([x,0,-.025]) cylinder(h=.86,r1=r+.80,r2=r);
        hull() for (x=[35.50,36.45])
            translate([x,0,2.29]) cylinder(h=.34,r1=r,r2=r+.29);
    }
}

module snap_lid_rail() {
    translate([0,0,-3.6]) mirror([0,0,1])
        linear_extrude(3.15)
            hull() {
                translate([20.5,3.2]) circle(3.2);
                translate([20.5,-3.2]) circle(3.2);
                translate([36.9,0]) circle(5.25);
            }
}

module snap_stud_print() {
    // Upright on a wide bonding foot. The locking shoulder expands <45°.
    rotate_extrude()
        polygon([
            [0,0],[4.35,0],[4.35,.84],[4.0,1.18],[2.45,1.18],
            [1.86,1.77],[1.86,6.48],[2.50,7.24],[2.50,7.44],
            [1.36,8.38],[0,8.38]
        ]);
}

module snap_stud_installed() {
    translate([36,0,-3.6]) snap_stud_print();
}

module snap_receiver_coupon(bore=4.68) {
    // Leave the root and active spring length identical to the actual latch.
    dots=bore > 4.74 ? 1 : bore > 4.62 ? 2 : 3;
    translate([-21.0,0,0])
        union() {
            intersection() {
                snap_base_rail(bore);
                translate([21,-9,-.01]) cube([20,18,3]);
            }
            for (i=[0:dots-1])
                translate([24.5,1.8*(i-(dots-1)/2),2.58])
                    cylinder(h=.47,r=.67);
        }
}

module snap_lid_coupon() {
    // A matching open-sided fixture references the exact 3.6 mm closed seam.
    // Two side feet register against the receiver root, away from spring arms.
    union() {
        translate([-.3,-7.1,0]) cube([22,14.2,2.8]);
        translate([-.3,-7.1,2.8]) cube([5.8,2.1,3.6]);
        translate([-.3,5.0,2.8]) cube([5.8,2.1,3.6]);
        // Tall side grips are clear of the receiver. They also provide
        // another object to print while the small test nub's tip cools.
        for (side = [0, 1]) {
            mirror([0, side, 0]) {
                translate([-.3,6.9,0]) cube([9.2,2.85,2.8]);
                translate([-.3,7.45,0]) cube([9.2,2.30,8.9]);
            }
        }
        translate([15,0,2.78]) linear_extrude(.57)
            difference() {
                circle(r=5.05);
                circle(r=4.48);
            }
    }
}

if (part=="receiver") snap_base_rail(hole);
if (part=="lid") snap_lid_rail();
if (part=="stud") snap_stud_print();
if (part=="stud-installed") snap_stud_installed();
if (part=="receiver-coupon") snap_receiver_coupon(hole);
if (part=="lid-coupon") snap_lid_coupon();
