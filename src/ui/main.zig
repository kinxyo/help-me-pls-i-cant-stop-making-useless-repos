//! entry file for ui module
const std = @import("std");
const gtk = @import("gtk.zig");

pub fn main() void {
    const app = gtk.new("com.kinxyo.imdaone", gtk.DEFAULT_FLAG);
    defer gtk.x_x(app);

    _ = gtk.listen(
        app,
        "activate",
        @ptrCast(
            &(@import("run.zig").run),
        ),
        null,
        null,
        0,
    );

    const status = gtk.run(@ptrCast(app), 0, null);
    std.process.exit(
        @intCast(status),
    );
}
