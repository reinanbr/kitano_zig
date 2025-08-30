const std = @import("std");
const testing = std.testing;
const kitano = @import("../src/lib.zig");
const logger_module = @import("../src/logger.zig");

test "logger creation and basic properties" {
    var logger = kitano.createLogger("TestLogger");
    defer logger.deinit();
    
    try testing.expect(std.mem.eql(u8, logger.name, "TestLogger"));
    try testing.expect(logger.level == kitano.LogLevel.INFO);
}

test "log levels numeric values" {
    try testing.expect(@intFromEnum(kitano.LogLevel.DEBUG) == 10);
    try testing.expect(@intFromEnum(kitano.LogLevel.INFO) == 20);
    try testing.expect(@intFromEnum(kitano.LogLevel.WARNING) == 30);
    try testing.expect(@intFromEnum(kitano.LogLevel.ERROR) == 40);
    try testing.expect(@intFromEnum(kitano.LogLevel.CRITICAL) == 50);
}

test "log level comparison and ordering" {
    try testing.expect(@intFromEnum(kitano.LogLevel.ERROR) > @intFromEnum(kitano.LogLevel.INFO));
    try testing.expect(@intFromEnum(kitano.LogLevel.CRITICAL) > @intFromEnum(kitano.LogLevel.WARNING));
    try testing.expect(@intFromEnum(kitano.LogLevel.DEBUG) < @intFromEnum(kitano.LogLevel.INFO));
}

test "logger level setting and getting" {
    var logger = kitano.createLogger("TestLogger");
    defer logger.deinit();
    
    logger.setLevel(kitano.LogLevel.ERROR);
    try testing.expect(logger.level == kitano.LogLevel.ERROR);
    
    logger.setLevel(kitano.LogLevel.DEBUG);
    try testing.expect(logger.level == kitano.LogLevel.DEBUG);
}

test "log level toString conversion" {
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.DEBUG.toString(), "DEBUG"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.INFO.toString(), "INFO"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.WARNING.toString(), "WARNING"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.ERROR.toString(), "ERROR"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.CRITICAL.toString(), "CRITICAL"));
}

test "log level color codes" {
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.DEBUG.toColor(), "\x1b[36m"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.INFO.toColor(), "\x1b[32m"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.WARNING.toColor(), "\x1b[33m"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.ERROR.toColor(), "\x1b[31m"));
    try testing.expect(std.mem.eql(u8, kitano.LogLevel.CRITICAL.toColor(), "\x1b[35m"));
}

test "log record creation" {
    const record = logger_module.LogRecord.init(
        kitano.LogLevel.INFO,
        "Test message",
        "TestLogger"
    );
    
    try testing.expect(record.level == kitano.LogLevel.INFO);
    try testing.expect(std.mem.eql(u8, record.message, "Test message"));
    try testing.expect(std.mem.eql(u8, record.logger_name, "TestLogger"));
    try testing.expect(record.timestamp > 0);
}

test "formatter creation and properties" {
    const formatter = logger_module.LogFormatter.init(
        "[{level}] {name}: {message}",
        true
    );
    
    try testing.expect(std.mem.eql(u8, formatter.format_string, "[{level}] {name}: {message}"));
    try testing.expect(formatter.use_colors == true);
}

test "handler creation and level filtering" {
    const formatter = logger_module.LogFormatter.init("test format", false);
    const handler = logger_module.Handler.init(kitano.LogLevel.WARNING, formatter);
    
    try testing.expect(handler.level == kitano.LogLevel.WARNING);
}

test "multiple loggers with different names" {
    var logger1 = kitano.createLogger("App");
    defer logger1.deinit();
    
    var logger2 = kitano.createLogger("Database");
    defer logger2.deinit();
    
    try testing.expect(std.mem.eql(u8, logger1.name, "App"));
    try testing.expect(std.mem.eql(u8, logger2.name, "Database"));
    try testing.expect(!std.mem.eql(u8, logger1.name, logger2.name));
}

test "logger methods exist and are callable" {
    var logger = kitano.createLogger("TestLogger");
    defer logger.deinit();
    
    // These should not crash - testing method existence
    logger.debug("Debug test");
    logger.info("Info test");
    logger.warning("Warning test");
    logger.err("Error test");
    logger.critical("Critical test");
}
