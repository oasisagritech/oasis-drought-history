// Drought History: pot label stakes and a centred weighing cradle
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// The cradle keeps each pot at the same place on the balance. Zero the balance with the empty cradle on it.
// Revision 3 (2026-12-18): tapered cradle wall with six extra windows; rounded, tapered label stake.
// Pot seat, drainage holes and label recess are unchanged.
include <oasis_lib.scad>
part = "all";  // "all" or one of: weigh-cradle, label-stake
pot_base = 75;
module weigh_cradle() {
  // tapered outer wall (91 mm at the bed, 2.4 mm wall at the rim), chamfered bed edge, rounded rim
  difference() {
    rotate_extrude($fn=96) offset(r=-1) offset(r=1)
      polygon([[0, 0], [pot_base/2 + 7.4, 0], [pot_base/2 + 8, 0.6], [pot_base/2 + 4.6, 10], [0, 10]]);
    translate([0,0,4]) cylinder(d1=pot_base, d2=pot_base + 6, h=10);
    for (a=[0:60:300]) rotate(a) translate([pot_base*0.28, 0, -1]) cylinder(d=14, h=8);
    for (a=[30:60:330]) rotate(a) translate([31, 0, -1]) cylinder(d=8, h=8);    // extra windows under the pot rim
  }
}
module label_stake() {
  difference() {
    union() {
      translate([0, 0, 0]) rbox_soft(34, 20, 2, 3, ch=0.4, top=0.4);
      // stem tapers from 6 mm to 4 mm and ends in the same point, with fillets into the label
      linear_extrude(2) offset(r=-1.5) offset(r=1.5) union() {
        polygon([[14, 1], [20, 1], [19, -60], [17, -68], [15, -60]]);
        translate([10, 0]) square([14, 2]);
      }
    }
    translate([3, 3, 1.4]) rbox(28, 14, 1, 1.5);   // writing recess
  }
}

mat_scale() if (part == "weigh-cradle") weigh_cradle();
mat_scale() if (part == "label-stake") label_stake();
mat_scale() if (part == "all") {
  translate([50, 50, 0]) weigh_cradle();
  translate([120, 70, 0]) label_stake();
}
