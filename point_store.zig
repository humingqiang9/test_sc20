const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "unnamed",
    
    // Метод для отображения точки
    pub fn display(self: Point) void {
        print("Point {{ name: {s}, x: {d:.2}, y: {d:.2} }}\n", .{ self.name, self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{ .x = 10.5, .y = 20.7, .name = "origin" };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name = ArrayList(u8).init(allocator);
    defer random_name.deinit();
    
    try random_name.appendSlice("point_data_");
    
    // Добавляем случайные числа к имени файла
    var seed: u64 = @truncate(@as(u64, @bitCast(std.time.milliTimestamp())));
    var prng = std.Random.DefaultPrng.init(seed);
    const random_num = prng.random().int(u32);
    
    try std.fmt.format(random_name.writer(), "{}.dat", .{random_num});
    
    // Сохраняем точку в файл
    const file = try std.fs.cwd().createFile(random_name.items, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try std.json.stringify(point, .{}, file.writer());
    
    print("Point data saved to file: {s}\n", .{random_name.items});
    
    // Проверяем, что файл создан
    const file_exists = std.fs.cwd().openFile(random_name.items, .{}) catch {
        print("Error: Could not open created file\n", .{});
        return;
    };
    defer file_exists.close();
    
    print("File successfully created and contains point data.\n", .{});
}