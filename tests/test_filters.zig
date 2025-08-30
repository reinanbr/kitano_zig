const std = @import("std");
const testing = std.testing;
const filters = @import("../src/filters.zig");
const logger_module = @import("../src/logger.zig");

test "name filter creation and filtering" {
    const filter = filters.Filter.init("Database");
    
    const record1 = logger_module.LogRecord.init(
        logger_module.LogLevel.INFO,
        "Connection established",
        "Database.Connection"
    );
    
    const record2 = logger_module.LogRecord.init(
        logger_module.LogLevel.INFO,
        "Application started",
        "App.Main"
    );
    
    try testing.expect(filter.filter(record1) == true);
    try testing.expect(filter.filter(record2) == false);
}

test "level filter creation and filtering" {
    const filter = filters.LevelFilter.init(
        logger_module.LogLevel.WARNING,
        logger_module.LogLevel.ERROR
    );
    
    const debug_record = logger_module.LogRecord.init(
        logger_module.LogLevel.DEBUG,
        "Debug message",
        "TestLogger"
    );
    
    const warning_record = logger_module.LogRecord.init(
        logger_module.LogLevel.WARNING,
        "Warning message",
        "TestLogger"
    );
    
    const error_record = logger_module.LogRecord.init(
        logger_module.LogLevel.ERROR,
        "Error message",
        "TestLogger"
    );
    
    const critical_record = logger_module.LogRecord.init(
        logger_module.LogLevel.CRITICAL,
        "Critical message",
        "TestLogger"
    );
    
    try testing.expect(filter.filter(debug_record) == false);
    try testing.expect(filter.filter(warning_record) == true);
    try testing.expect(filter.filter(error_record) == true);
    try testing.expect(filter.filter(critical_record) == false);
}

test "message filter creation and filtering" {
    const filter = filters.MessageFilter.init("database");
    
    const record1 = logger_module.LogRecord.init(
        logger_module.LogLevel.INFO,
        "Database connection failed",
        "TestLogger"
    );
    
    const record2 = logger_module.LogRecord.init(
        logger_module.LogLevel.INFO,
        "Application started successfully",
        "TestLogger"
    );
    
    try testing.expect(filter.filter(record1) == true);
    try testing.expect(filter.filter(record2) == false);
}

test "message filter case sensitivity" {
    const filter = filters.MessageFilter.init("ERROR");
    
    const record_upper = logger_module.LogRecord.init(
        logger_module.LogLevel.ERROR,
        "An ERROR occurred",
        "TestLogger"
    );
    
    const record_lower = logger_module.LogRecord.init(
        logger_module.LogLevel.ERROR,
        "An error occurred",
        "TestLogger"
    );
    
    try testing.expect(filter.filter(record_upper) == true);
    try testing.expect(filter.filter(record_lower) == false);
}
