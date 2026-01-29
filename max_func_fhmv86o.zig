const std = @import("std");

fn max(a: i64, b: i64) i64 {
    if (a > b) {
        return a;
    }
    return b;
}

pub fn main() void {
    const a: i64 = 10;
    const b: i64 = 20;
    const resultado = max(a, b);
    std.debug.print("El máximo entre {} y {} es: {}\n", .{ a, b, resultado });
}
