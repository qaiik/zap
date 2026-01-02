const hilo32 = @import("../types/hilo.zig").hilo32;
pub inline fn add32(a: u32, b: u32, cin: ?u32) hilo32 {
    var real_cin: u32 = 0;
    if (cin != null) {
        real_cin = cin.?;
    }

    var lo = a +% b;
    const carry1: u32 = if (lo < a) 1 else 0;

    lo = lo +% real_cin;
    const carry2: u32 = if (lo < real_cin) 1 else 0;

    return hilo32{ .lo = lo, .hi = carry1 + carry2 };
}
