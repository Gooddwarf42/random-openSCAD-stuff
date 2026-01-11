// teca semplice con dimensione (esterna) parametrizzata
$fa=1;
$fs=0.4;

length = 270;
height = 230;
depth = 70;
thickness = 2;
bar_width = 20;

module side(side_length){
    cube([side_length, thickness, bar_width]);
    cube([side_length, bar_width, thickness]);
}

module corner(a,b,c){
    side(a);
    translate([0,b,0])
    rotate([0,0,-90])
        side(b);
    translate([0,0,c])
    rotate([0,90,0])
        side(c);
}


corner(length, depth, height);

translate([length, depth, 0])
    rotate([0,0,180])
    corner(length, depth, height);

translate([length, 0, 0])
    rotate([0,0,90])
    corner(depth, length, height);

translate([0, depth, 0])
    rotate([0,0,-90])
    corner(depth, length, height);
