const std = @import("std");
const log = std.log;
const Io = std.Io;
pub const sdl = @cImport({
    @cInclude("SDL3/SDL.h");
});

pub fn show_windows() !void {
    const window = sdl.SDL_CreateWindow(
        "SomeWindow",
        800,
        600,
        sdl.SDL_WINDOW_RESIZABLE,
    );

    if (sdl.SDL_Init(sdl.SDL_INIT_VIDEO) == false) {
        log.err("SDL_Init error: {s}", .{sdl.SDL_GetError()});
        return error.SDLInitFailed;
    }
    defer sdl.SDL_Quit();

    if (window == null) {
        log.err("SDL_CreateWindow error: {s}", .{sdl.SDL_GetError()});
        return error.WindowCreateFailed;
    }
    defer sdl.SDL_DestroyWindow(window);

    const renderer = sdl.SDL_CreateRenderer(window, null);
    if (renderer == null) {
        log.err("SDL_CreateRenderer error: {s}", .{sdl.SDL_GetError()});
        return;
    }
    defer sdl.SDL_DestroyRenderer(renderer);

    var event: sdl.SDL_Event = undefined;
    var running = true;
    while (running) {
        while (sdl.SDL_PollEvent(&event) == true) {
            switch (event.type) {
                sdl.SDL_EVENT_QUIT => running = false, // kliknięcie X w oknie
                sdl.SDL_EVENT_WINDOW_CLOSE_REQUESTED => running = false, // alternatywnie
                else => {},
            }
        }

        _ = sdl.SDL_SetRenderDrawColor(renderer, 0, 0, 0, 255);
        _ = sdl.SDL_RenderClear(renderer);

        var square = sdl.SDL_FRect{ .x = 100, .y = 100, .w = 50, .h = 70 };

        _ = sdl.SDL_SetRenderDrawColor(renderer, 100, 100, 100, 255);
        _ = sdl.SDL_RenderFillRect(renderer, &square);
        _ = sdl.SDL_SetRenderDrawColor(renderer, 255, 255, 255, 255);
        _ = sdl.SDL_RenderRect(renderer, &square);

        _ = sdl.SDL_RenderPresent(renderer);

        sdl.SDL_Delay(16);
    }
}
