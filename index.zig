const std = @import("std");
const addhl = @import("./lib/addhl.zig").add32;
const print = std.debug.print;
pub const ZigInt64 = struct {
    arms: std.array_list.AlignedManaged(u64),
};

fn pow2(comptime x: usize) u64 {
    return 1 << x;
}

pub fn main() !void {
    print("{}\n", .{addhl(4294967295, 4294967295, 0)});
}
