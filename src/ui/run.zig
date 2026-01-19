//! render loop of ui module
const gtk = @import("gtk.zig");

pub fn run(app: *gtk.App, user_data: ?*anyopaque) callconv(.c) void {
    _ = user_data;

    const widget_window = gtk.new_window(app);
    const window: [*c]gtk.Window = @ptrCast(widget_window);

    gtk.window_title(window, "No Title");
    gtk.default_size(window, 400, 300);

    gtk.present(window);
}
