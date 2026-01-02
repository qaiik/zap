pub fn supports64() bool {
    return @bitSizeOf(usize) == 64;
}
