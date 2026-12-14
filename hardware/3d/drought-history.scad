// Drought History: pot label stakes and a centred weighing cradle
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// The cradle keeps each pot at the same place on the balance. Zero the balance with the empty cradle on it.
include <oasis_lib.scad>
part = "all";  // "all" or one of: weigh-cradle, label-stake
pot_base = 75;
module weigh_cradle() {
  difference() {
    cylinder(d=pot_base + 16, h=10);
    translate([0,0,4]) cylinder(d1=pot_base, d2=pot_base + 6, h=10);
    for (a=[0:60:300]) rotate(a) translate([pot_base*0.28, 0, -1]) cylinder(d=14, h=8);
  }
}
module label_stake() { difference() { union() { rbox(34, 20, 2, 2); translate([14, -60, 0]) cube([6, 61, 2]); } translate([3, 3, 1.4]) cube([28, 14, 1]); } translate([17,-60,0]) rotate([0,0,0]) linear_extrude(2) polygon([[-3,0],[3,0],[0,-8]]); }

if (part == "weigh-cradle") weigh_cradle();
if (part == "label-stake") label_stake();
if (part == "all") {
  translate([50, 50, 0]) weigh_cradle();
  translate([120, 70, 0]) label_stake();
}
