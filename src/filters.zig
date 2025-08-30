const std = @import("std");
const logger = @import("logger.zig");

pub const Filter = struct {
    name: []const u8,
    
    pub fn init(name: []const u8) Filter {
        return Filter{ .name = name };
    }
    
    pub fn filter(self: Filter, record: logger.LogRecord) bool {
        return std.mem.startsWith(u8, record.logger_name, self.name);
    }
};

pub const LevelFilter = struct {
    min_level: logger.LogLevel,
    max_level: logger.LogLevel,
    
    pub fn init(min_level: logger.LogLevel, max_level: logger.LogLevel) LevelFilter {
        return LevelFilter{
            .min_level = min_level,
            .max_level = max_level,
        };
    }
    
    pub fn filter(self: LevelFilter, record: logger.LogRecord) bool {
        const level_value = @intFromEnum(record.level);
        return level_value >= @intFromEnum(self.min_level) and level_value <= @intFromEnum(self.max_level);
    }
};

pub const MessageFilter = struct {
    pattern: []const u8,
    
    pub fn init(pattern: []const u8) MessageFilter {
        return MessageFilter{ .pattern = pattern };
    }
    
    pub fn filter(self: MessageFilter, record: logger.LogRecord) bool {
        return std.mem.indexOf(u8, record.message, self.pattern) != null;
    }
};
