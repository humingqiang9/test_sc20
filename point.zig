const std = @import("std");

const Point = struct {
    x: f64,
    y: f64,
    
    fn toString(self: Point) []const u8 {
        return std.fmt.allocPrint(std.heap.page_allocator, "({}, {})", .{ self.x, self.y }) catch unreachable;
    }
};

pub fn main() !void {
    const stdout_file = std.out.writer();
    
    // Создаем точку
    const point1 = Point{ .x = 3.5, .y = 7.2 };
    const point2 = Point{ .x = -1.0, .y = 4.8 };
    
    // Выводим информацию о точках
    try stdout_file.print("Точка 1: {}\n", .{point1.toString()});
    try stdout_file.print("Точка 2: {}\n", .{point2.toString()});
    
    // Вычисляем расстояние между точками
    const dx = point1.x - point2.x;
    const dy = point1.y - point2.y;
    const distance = @sqrt(dx * dx + dy * dy);
    
    try stdout_file.print("Расстояние между точками: {:.2}\n", .{distance});
}
