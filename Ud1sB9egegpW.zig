// Zig error handling using union enums
const std = @import("std");

// Define a custom error set
const MyError = error{
    InvalidInput,
    FileNotFound,
    OutOfMemory,
    NetworkError,
};

// Define a union enum to represent either success or error
const Result = union(enum) {
    success: i32,
    error: MyError,
};

// Another example with string result
const StringResult = union(enum) {
    success: []const u8,
    error: MyError,
};

// Function that may return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    return Result{ .success = a / b };
}

// Function that returns a string or error
fn readFile(allocator: std.mem.Allocator, filename: []const u8) ![]u8 {
    // Simulate file reading that might fail
    if (std.mem.eql(u8, filename, "missing.txt")) {
        return MyError.FileNotFound;
    }
    
    // Simulate successful read
    return try allocator.dupe(u8, "Hello, Zig error handling!");
}

// Function demonstrating the use of union enums for error handling
fn processWithUnion(result: Result) void {
    switch (result) {
        .success => |value| {
            std.debug.print("Success: {d}\n", .{value});
        },
        .error => |err| {
            std.debug.print("Error occurred: {any}\n", .{err});
        },
    }
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Example 1: Using our custom Result union
    std.debug.print("=== Using Union Enums for Error Handling ===\n", .{});
    
    // Test successful division
    const result1 = divide(10, 2);
    processWithUnion(result1);
    
    // Test division by zero (error case)
    const result2 = divide(10, 0);
    processWithUnion(result2);
    
    // Example 2: Standard Zig error handling with !
    std.debug.print("\n=== Standard Zig Error Handling ===\n", .{});
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Successful file read
    const content = readFile(allocator, "existing.txt") catch |err| {
        std.debug.print("Caught error: {any}\n", .{err});
        return err;
    };
    defer allocator.free(content);
    
    try stdout.print("File content: {s}\n", .{content});
    
    // Failed file read
    _ = readFile(allocator, "missing.txt") catch |err| {
        std.debug.print("Caught error: {any}\n", .{err});
    };
    
    // Example 3: Using if-else pattern with error unions
    std.debug.print("\n=== Error Union Pattern Matching ===\n", .{});
    
    const maybe_result: Result = Result{ .success = 42 };
    
    if (maybe_result) |value| {
        std.debug.print("Got value: {d}\n", .{value});
    } else |err| {
        std.debug.print("Got error: {any}\n", .{err});
    }
    
    // Example with error
    const maybe_error: Result = Result{ .error = MyError.OutOfMemory };
    
    if (maybe_error) |value| {
        std.debug.print("Got value: {d}\n", .{value});
    } else |err| {
        std.debug.print("Got error: {any}\n", .{err});
    }
    
    try stdout.print("\nProgram completed successfully!\n", .{});
}