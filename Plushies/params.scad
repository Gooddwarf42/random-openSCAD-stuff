// General params
scaling_factor = 1;
is_seaming_allowance_in_inches = true;
seaming_allowance = 0.25;
thickness_seaming_allowance_grooves = 2;
chamfer = false;
height = 2;

// svg path and info path/positioning
// the svg is expected to have file_name.svg name
// the info file is expected to have file_name.info.svg name
folder = ""; // Folder to svg here
file_name = ""; // svg file name without extension here
has_info = false;
info_x_translate = 10 * scaling_factor;
info_y_translate = -15 * scaling_factor;

// identification text
has_text = true;
pattern_name = "Wyvern and Dragon";
pattern_part = "Foot Bottom";
text_size = 2.5;
text_x_translate = -1.25 * scaling_factor;
text_y_translate = -16 * scaling_factor;
text_rotation = 90;

// Connection bits parameters. Ideally leave these as they are (except for grid_extent)
grid_spacing = 20;
grid_thickness= 1;
grid_extent = 150; // ideally half of the svg size