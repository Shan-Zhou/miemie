//! By convention, root.zig is the root source file when making a library.
const std = @import("std");
const win32 = @import("win32");
const L = std.unicode.utf8ToUtf16LeStringLiteral;

pub fn startApp() c_int {
    const mb_result = win32.MessageBoxW(
        null,
        L("🐐⚠️"),
        L("MieMie🐐"),
        win32.MESSAGEBOX_STYLE{ .OKCANCEL = 1, .ICONASTERISK = 1 },
    );
    _ = mb_result;

    return 0;
}
