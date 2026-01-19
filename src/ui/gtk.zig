//! namespace file for gtk bindings
const g = @cImport(@cInclude("gtk/gtk.h"));

// Constants
pub const DEFAULT_FLAG = g.G_APPLICATION_DEFAULT_FLAGS;
pub const App = g.GtkApplication;
pub const Widget = g.GtkWidget;
pub const Window = g.GtkWindow;

// Fns
pub const new = g.gtk_application_new;
pub const x_x = g.g_object_unref;

pub const listen = g.g_signal_connect_data;
pub const run = g.g_application_run;

pub const new_window = g.gtk_application_window_new;
pub const window_title = g.gtk_window_set_title;
pub const default_size = g.gtk_window_set_default_size;

pub const present = g.gtk_window_present;

// Type-safety
pub const Callback = *const fn (*App, ?*anyopaque) callconv(.c) void;
