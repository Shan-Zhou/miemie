const std = @import("std");
const LPCWSTR = std.os.windows.LPCWSTR;
const HWND = std.os.windows.HWND;

pub const MESSAGEBOX_STYLE = packed struct(u32) {
    OKCANCEL: u1 = 0,
    ABORTRETRYIGNORE: u1 = 0,
    YESNO: u1 = 0,
    _3: u1 = 0,
    ICONHAND: u1 = 0,
    ICONQUESTION: u1 = 0,
    ICONASTERISK: u1 = 0,
    USERICON: u1 = 0,
    DEFBUTTON2: u1 = 0,
    DEFBUTTON3: u1 = 0,
    _10: u1 = 0,
    _11: u1 = 0,
    SYSTEMMODAL: u1 = 0,
    TASKMODAL: u1 = 0,
    HELP: u1 = 0,
    NOFOCUS: u1 = 0,
    SETFOREGROUND: u1 = 0,
    DEFAULT_DESKTOP_ONLY: u1 = 0,
    TOPMOST: u1 = 0,
    RIGHT: u1 = 0,
    RTLREADING: u1 = 0,
    SERVICE_NOTIFICATION: u1 = 0,
    _22: u1 = 0,
    _23: u1 = 0,
    _24: u1 = 0,
    _25: u1 = 0,
    _26: u1 = 0,
    _27: u1 = 0,
    _28: u1 = 0,
    _29: u1 = 0,
    _30: u1 = 0,
    _31: u1 = 0,
    // ICONERROR (bit index 4) conflicts with ICONHAND
    // ICONINFORMATION (bit index 6) conflicts with ICONASTERISK
    // ICONSTOP (bit index 4) conflicts with ICONHAND
    // SERVICE_NOTIFICATION_NT3X (bit index 18) conflicts with TOPMOST
};

pub const MESSAGEBOX_RESULT = enum(i32) {
    OK = 1,
    CANCEL = 2,
    ABORT = 3,
    RETRY = 4,
    IGNORE = 5,
    YES = 6,
    NO = 7,
    CLOSE = 8,
    HELP = 9,
    TRYAGAIN = 10,
    CONTINUE = 11,
    ASYNC = 32001,
    TIMEOUT = 32000,
};

pub extern "user32" fn MessageBoxW(
    hWnd: ?HWND,
    lpText: ?LPCWSTR,
    lpCaption: ?LPCWSTR,
    uType: MESSAGEBOX_STYLE,
) callconv(.winapi) MESSAGEBOX_RESULT;
