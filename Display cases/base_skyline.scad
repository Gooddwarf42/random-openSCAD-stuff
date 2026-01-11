// base per teca semplice con dimensioni parametrizzate
$fa=1;
$fs=0.4;

// orco can, come fare...?
length = 270;
depth = 70;

// height of the base
height = 6;

// parameters for the grooves
offset = 5;
thickness = 4.5;
groove_depth = 3;

// dependent parameters
base_length = length + (2 * offset);
base_depth = depth + (2 * offset);

module corner_groove(){
    translate([0,-(base_depth/2 - thickness/2 - offset), height - groove_depth])
    scale([1.001,1,1])
        cube([base_length, thickness, height], center = true);
    
    translate([-(base_length/2 - thickness/2 - offset), 0, height - groove_depth])
    scale([1, 1.001, 1])
        cube([thickness, base_depth, height], center = true);
}


difference()
{
    //making the base
    cube([base_length, base_depth, height], center = true);
    {
        // drawing positive grooves here
        corner_groove();
        rotate([0,0,180])
            corner_groove();
    }
}