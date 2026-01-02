const std = @import("std");
pub const ZigInt64 = struct {
    arms: std.array_list.AlignedManaged(u64),
};

fn pow2(comptime x: usize) u64 {
    return 1 << x;
}
