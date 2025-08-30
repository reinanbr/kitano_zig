const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const Allocator = std.mem.Allocator;

pub const LogLevel = enum(u8) {
    DEBUG = 10,
    INFO = 20,
    WARNING = 30,
    ERROR = 40,
    CRITICAL = 50,

    pub fn toString(self: LogLevel) []const u8 {
        return switch (self) {
            .DEBUG => "DEBUG",
            .INFO => "INFO",
            .WARNING => "WARNING",
            .ERROR => "ERROR",
            .CRITICAL => "CRITICAL",
        };
    }

    pub fn toColor(self: LogLevel) []const u8 {
        return switch (self) {
            .DEBUG => "\x1b[36m",    // Cyan
            .INFO => "\x1b[32m",     // Green
            .WARNING => "\x1b[33m",  // Yellow
            .ERROR => "\x1b[31m",    // Red
            .CRITICAL => "\x1b[35m", // Magenta
        };
    }
};

pub const LogRecord = struct {
    level: LogLevel,
    message: []const u8,
    logger_name: []const u8,
    timestamp: i64,
    
    pub fn init(level: LogLevel, message: []const u8, logger_name: []const u8) LogRecord {
        return LogRecord{
            .level = level,
            .message = message,
            .logger_name = logger_name,
            .timestamp = std.time.timestamp(),
        };
    }
};

pub const LogFormatter = struct {
    format_string: []const u8,
    use_colors: bool,

    pub fn init(format_string: []const u8, use_colors: bool) LogFormatter {
        return LogFormatter{
            .format_string = format_string,
            .use_colors = use_colors,
        };
    }

    pub fn format(self: LogFormatter, record: LogRecord) void {
        const reset_color = "\x1b[0m";
        const timestamp = record.timestamp;
        
        if (self.use_colors) {
            print("{s}[{s}] {s} - {s}: {s}{s}\n", .{
                record.level.toColor(),
                record.level.toString(),
                record.logger_name,
                formatTimestamp(timestamp),
                record.message,
                reset_color,
            });
        } else {
            print("[{s}] {s} - {s}: {s}\n", .{
                record.level.toString(),
                record.logger_name,
                formatTimestamp(timestamp),
                record.message,
            });
        }
    }

    fn formatTimestamp(timestamp: i64) []const u8 {
        // Simplified timestamp formatting
        _ = timestamp;
        return "2024-01-01 00:00:00";
    }
};

pub const Handler = struct {
    level: LogLevel,
    formatter: LogFormatter,

    pub fn init(level: LogLevel, formatter: LogFormatter) Handler {
        return Handler{
            .level = level,
            .formatter = formatter,
        };
    }

    pub fn handle(self: Handler, record: LogRecord) void {
        if (@intFromEnum(record.level) >= @intFromEnum(self.level)) {
            self.formatter.format(record);
        }
    }
};

pub const Logger = struct {
    name: []const u8,
    level: LogLevel,

    pub fn init(name: []const u8) Logger {
        return Logger{
            .name = name,
            .level = LogLevel.INFO,
        };
    }

    pub fn setLevel(self: *Logger, level: LogLevel) void {
        self.level = level;
    }

    pub fn log(self: Logger, level: LogLevel, message: []const u8) void {
        if (@intFromEnum(level) >= @intFromEnum(self.level)) {
            const record = LogRecord.init(level, message, self.name);
            const formatter = LogFormatter.init("", true);
            formatter.format(record);
        }
    }

    pub fn debug(self: Logger, message: []const u8) void {
        self.log(LogLevel.DEBUG, message);
    }

    pub fn info(self: Logger, message: []const u8) void {
        self.log(LogLevel.INFO, message);
    }

    pub fn warning(self: Logger, message: []const u8) void {
        self.log(LogLevel.WARNING, message);
    }

    pub fn err(self: Logger, message: []const u8) void {
        self.log(LogLevel.ERROR, message);
    }

    pub fn critical(self: Logger, message: []const u8) void {
        self.log(LogLevel.CRITICAL, message);
    }

    pub fn deinit(self: *Logger) void {
        // No cleanup needed for simplified version
        _ = self;
    }
};

// ============== TESTS ==============

test "log level values" {
    const testing = std.testing;
    
    try testing.expect(@intFromEnum(LogLevel.DEBUG) == 10);
    try testing.expect(@intFromEnum(LogLevel.INFO) == 20);
    try testing.expect(@intFromEnum(LogLevel.WARNING) == 30);
    try testing.expect(@intFromEnum(LogLevel.ERROR) == 40);
    try testing.expect(@intFromEnum(LogLevel.CRITICAL) == 50);
}

test "log level string conversion" {
    const testing = std.testing;
    
    try testing.expect(std.mem.eql(u8, LogLevel.DEBUG.toString(), "DEBUG"));
    try testing.expect(std.mem.eql(u8, LogLevel.INFO.toString(), "INFO"));
    try testing.expect(std.mem.eql(u8, LogLevel.WARNING.toString(), "WARNING"));
    try testing.expect(std.mem.eql(u8, LogLevel.ERROR.toString(), "ERROR"));
    try testing.expect(std.mem.eql(u8, LogLevel.CRITICAL.toString(), "CRITICAL"));
}

test "log level color codes" {
    const testing = std.testing;
    
    try testing.expect(std.mem.eql(u8, LogLevel.DEBUG.toColor(), "\x1b[36m"));
    try testing.expect(std.mem.eql(u8, LogLevel.INFO.toColor(), "\x1b[32m"));
    try testing.expect(std.mem.eql(u8, LogLevel.WARNING.toColor(), "\x1b[33m"));
    try testing.expect(std.mem.eql(u8, LogLevel.ERROR.toColor(), "\x1b[31m"));
    try testing.expect(std.mem.eql(u8, LogLevel.CRITICAL.toColor(), "\x1b[35m"));
}

test "log record creation" {
    const testing = std.testing;
    
    const record = LogRecord.init(
        LogLevel.INFO,
        "Test message",
        "TestLogger"
    );
    
    try testing.expect(record.level == LogLevel.INFO);
    try testing.expect(std.mem.eql(u8, record.message, "Test message"));
    try testing.expect(std.mem.eql(u8, record.logger_name, "TestLogger"));
    try testing.expect(record.timestamp > 0);
}

test "formatter creation" {
    const testing = std.testing;
    
    const formatter = LogFormatter.init(
        "[{level}] {name}: {message}",
        true
    );
    
    try testing.expect(std.mem.eql(u8, formatter.format_string, "[{level}] {name}: {message}"));
    try testing.expect(formatter.use_colors == true);
}
