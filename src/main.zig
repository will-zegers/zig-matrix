const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    const data = [_]f32{ 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0xa, 0xb, 0xc, 0xd, 0xe, 0xf };
    const m = Matrix(f32){
        .data = &data,
        .m = 4,
        .n = 4,
    };
    const target = m.at(1, 2);
    print("{d}\n", .{target});

    const zeros = Matrix(i32).zero(3, 3);
    const target2 = zeros.at(1, 1);
    print("{d}\n", .{target2});
    const shape = zeros.shape();
    print("{}x{}\n", shape);
}

fn Matrix(T: type) type {
    return struct {
        const Self = @This();

        data: []const T,
        m: usize,
        n: usize,

        pub inline fn at(self: Self, row: usize, col: usize) T {
            return self.data[self.m * row + col];
        }

        pub fn shape(self: Self) struct { usize, usize } {
            return .{ self.m, self.n };
        }

        pub fn zero(comptime m: usize, comptime n: usize) Self {
            return Self{
                .data = &[_]T{0} ** (m * n),
                .m = m,
                .n = n,
            };
        }
    };
}
