draw_set_alpha(0.5);
var cell_size = 7; // size of each cell in pixels
var x_offset = 32;
var y_offset = 32;



for (var i = 0; i < array_length(rooms); i++) {
    for (var j = 0; j < array_length(rooms[i]); j++) {
        var val = rooms[i][j];

        // Determine color
        if (val == 0) {
            draw_set_color(c_gray); // empty
        } 
        else if (start != -1 && i == start[0] && j == start[1]) {
            draw_set_color(c_red); // starting room
        }
        else if (boss != -1 && i == boss[0] && j == boss[1]) {
            draw_set_color(c_blue); // boss room
        } 
        else if (current_room != -1 && i == current_room[0] && j == current_room[1]) {
            draw_set_color(c_fuchsia); // current room
        }
        else if (val == 1){
            draw_set_color(c_green); // normal room
        }

        // Draw the cell
        draw_rectangle(
            x_offset + i * cell_size, y_offset + j * cell_size,
            x_offset + (i + 1) * cell_size, y_offset + (j + 1) * cell_size,
            false
        );
    }
}

draw_set_color(c_white); // reset color
draw_set_alpha(1);
