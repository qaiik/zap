const hilo32 = @import("../types/hilo.zig").hilo32;
pub fn add32(a: u32, b: u32) hilo32 {
    var result: hilo32 = .{ 0, 0 };
    var lo = a ^ b;
    var carry = (a & b) << 1;

    while (carry != 0) : (carry = (lo & carry) << 1) {
        lo = lo ^ carry;
    }

    var hi: u32 = 0;
    if (lo < a) {
        hi = 1;
    }
    result.lo = lo;
    result.hi = hi;
    return result;
}
