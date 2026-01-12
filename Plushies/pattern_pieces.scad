// CONSTANTS
EPS = 0.01;
INCH = 25.4;

include<params.scad>

// NOTE: This assumes the vector we import is the *outer* pattern,
// i.e. with seaming allowance included
// Thus, we need to first offset it to obtain the *real* pattern
// then do all the scaling we desire and newly offset to obtain the appropriate seaming allowance
// One day this will be done properly, maybe

seaming_allowance_mm = is_seaming_allowance_in_inches ? seaming_allowance * INCH : seaming_allowance;

// Computed
svg_path = str(folder, file_name, ".svg");
svg_info_path = str(folder, file_name, ".info.svg");

// Debug views
show_pattern = false;
show_seaming = false;
show_connectors = false;
show_info = false;
show_text = false;


module actual_seaming(path, sf = 1){
    scale(sf)
    offset(delta = -seaming_allowance_mm)
        import(path, center = true);
}

module add_allowances(){
    offset(delta = seaming_allowance_mm, chamfer = chamfer)
        children();
}

module outline(outline_height = 10){
    difference()
    {
        linear_extrude(outline_height, center = true)
        offset(thickness_seaming_allowance_grooves/2)
            children();
        
        linear_extrude(outline_height + EPS, center = true)
        offset(-thickness_seaming_allowance_grooves/2)
            children();
    }
}

// I need some kind of "universal" way to remove some bits from the outline, so that I don't obtain two disconnected parts after making the difference
module grid_connectors(spacing=20, width=2, size=1000, grid_height = 11) {
    linear_extrude(grid_height, center = true){
        for (x = [-size : spacing : size])
            translate([x,0])
                square([width, 2*size], center=true);

        for (y = [-size : spacing : size])
            translate([0,y])
                square([2*size, width], center=true);
    }
}

module seam_groove(){
    height = 10;
    difference(){
        outline(height)
            actual_seaming(svg_path, scaling_factor);
        
        grid_connectors(grid_spacing, grid_thickness, grid_extent, height + 1);
    }
}

module info(){
    linear_extrude(height + EPS, center=true){
        translate([info_x_translate, info_y_translate])
        scale(scaling_factor)
            import(svg_info_path, center = true);
    }
}

module compose_text(){
    scale(scaling_factor){
        text(pattern_name, size=text_size, font="Arial");
        translate([0, -1.4*text_size])
            text(str(pattern_part, " (scale ", scaling_factor, ")"), size=text_size, font="Arial");
    }
}

module pattern_label() {
    linear_extrude(height / 2 + EPS)
        translate([text_x_translate, text_y_translate]) 
        rotate([0,0,text_rotation])
        compose_text();
}


difference(){    
    // bulk of the thing
    linear_extrude(height, center=true){
        add_allowances()
            actual_seaming(svg_path, scaling_factor);
    }
    
    seam_groove();
    if(has_text){
        pattern_label();
    }
    if(has_info){
        info();
    }
}


// DEBUG
if(show_pattern){
    color("yellow")
    linear_extrude(100, center = true){
        add_allowances()
            actual_seaming(svg_path, scaling_factor);
    }
}

if(show_seaming){
    color("red")
    outline(110)
        actual_seaming(svg_path, scaling_factor);
}

if(show_connectors){
    color("blue")
    grid_connectors(grid_spacing, grid_thickness, grid_extent, 120);
}

if(show_info && has_info){
    color("green")
    info();
}

if(show_text){
    color("black")
    pattern_label();
}



