const logger = @import("logger.zig");

pub const Logger = logger.Logger;
pub const LogLevel = logger.LogLevel;
pub const LogFormatter = logger.LogFormatter;

pub fn createLogger(name: []const u8) Logger {
    return Logger.init(name);
}
