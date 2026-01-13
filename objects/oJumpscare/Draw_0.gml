/// @description Draw video (following tutorial approach)

// Get actual view dimensions
var view_w = camera_get_view_width(view_camera[0]);
var view_h = camera_get_view_height(view_camera[0]);
var view_x = camera_get_view_x(view_camera[0]);
var view_y = camera_get_view_y(view_camera[0]);

// Draw black background covering entire view
draw_set_color(c_black);
draw_rectangle(view_x, view_y, view_x + view_w, view_y + view_h, false);

// Get video data - returns [status, surface, color_info]
var results = video_draw();

// Check if results is valid and status is 0 (success)
if (is_array(results) && array_length(results) >= 2 && results[0] == 0) {
    var surf = results[1];

    if (surface_exists(surf)) {
        // Get surface dimensions
        var sw = surface_get_width(surf);
        var sh = surface_get_height(surf);

        // Calculate scale to fit within view while maintaining aspect ratio
        var scale_x = view_w / sw;
        var scale_y = view_h / sh;
        var scale = min(scale_x, scale_y);  // Use min to fit entirely within view

        // Calculate centered position
        var draw_w = sw * scale;
        var draw_h = sh * scale;
        var draw_x = view_x + (view_w - draw_w) / 2;
        var draw_y = view_y + (view_h - draw_h) / 2;

        draw_surface_ext(surf, draw_x, draw_y, scale, scale, 0, c_white, 1);
    }
}
