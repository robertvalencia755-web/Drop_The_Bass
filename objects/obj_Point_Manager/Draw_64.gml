//draw_text(50, 20, "Points: " + string(points) + "/" + string(goal));
//draw_text(20, 40, songTime);
//draw_text(20, 60, travelTime);


draw_sprite_ext(Score_Bar, calculatePointFraction(points, goal), 180, 40,
    0.5, 0.5, 0, c_white, 1);

// Fade overlay
if (fadeAlpha > 0) {
    draw_set_alpha(fadeAlpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1.0);
}