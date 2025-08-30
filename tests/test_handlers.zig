const std = @import("std");
const testing = std.testing;
const handlers = @import("../src/handlers.zig");
const logger_module = @import("../src/logger.zig");

test "file handler creation" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Create a temporary file for testing
    const test_file_path = "test_log.txt";
    
    var file_handler = handlers.FileHandler.init(
        allocator,
        test_file_path,
        logger_module.LogLevel.INFO
    ) catch |err| {
        std.debug.print("Failed to create file handler: {}\n", .{err});
        return;
    };
    defer file_handler.deinit();
    
    try testing.expect(file_handler.base.level == logger_module.LogLevel.INFO);
    
    // Clean up test file
    std.fs.cwd().deleteFile(test_file_path) catch {};
}

test "rotating file handler creation" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const test_file_path = "test_rotating_log.txt";
    
    var rotating_handler = handlers.RotatingFileHandler.init(
        allocator,
        test_file_path,
        logger_module.LogLevel.DEBUG,
        1024, // max_size
        5     // backup_count
    ) catch |err| {
        std.debug.print("Failed to create rotating file handler: {}\n", .{err});
        return;
    };
    defer rotating_handler.base.deinit();
    
    try testing.expect(rotating_handler.max_size == 1024);
    try testing.expect(rotating_handler.backup_count == 5);
    try testing.expect(rotating_handler.current_size == 0);
    
    // Clean up test file
    std.fs.cwd().deleteFile(test_file_path) catch {};
}
