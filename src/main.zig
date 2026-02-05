const std = @import("std");
const Io = std.Io;

const zig_sdl3_template = @import("zig_sdl3_template");

pub fn main() !void {
    try zig_sdl3_template.show_windows();
}
