const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    z: f64 = 0.0,  // по умолчанию z = 0
};

pub fn main() !void {
    // Создаем экземпляр точки
    const my_point = Point{
        .x = 3.14,
        .y = 2.71,
        .z = 1.41,
    };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.clock_gettime(.realtime, &seed);
        break :blk seed;
    });
    const rand = prng.random();
    
    // Создаем случайное имя файла
    var file_name_buffer: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name_buffer) |*byte| {
        byte.* = charset[rand.intRangeAtMost usize(0, charset.len - 1)];
    }
    
    // Добавляем расширение .dat
    var file_name = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.dat", .{file_name_buffer[0..]});
    defer std.heap.page_allocator.free(file_name);
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().writeStruct(my_point);
    
    print("Структура точки сохранена в файл: {s}\n", .{file_name});
    print("Координаты точки: x={d}, y={d}, z={d}\n", .{ my_point.x, my_point.y, my_point.z });
}