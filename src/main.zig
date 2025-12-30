const std = @import("std");
const app = @import("app");
const win = std.os.windows;

pub export fn wWinMain(
    hinstance: win.HINSTANCE,
    _: ?win.HINSTANCE, // [hPrevInstance: HINSTANCE] A handle to the previous instance of the application. This parameter is always NULL.
    cmdline: [*:0]u16,
    cmdshow: win.INT,
) callconv(.winapi) win.INT {
    _ = hinstance;
    _ = cmdline;
    _ = cmdshow;

    const ret = app.startApp();

    return ret;
}
