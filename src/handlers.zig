const std = @import("std");
const logger = @import("logger.zig");

pub const FileHandler = struct {
    base: logger.Handler,
    file: std.fs.File,
    allocator: std.mem.Allocator,

    pub fn init(allocator: std.mem.Allocator, file_path: []const u8, level: logger.LogLevel) !FileHandler {
        const file = try std.fs.cwd().createFile(file_path, .{ .truncate = false });
        const formatter = logger.LogFormatter.init("[{level}] {name} - {time}: {message}", false);
        
        return FileHandler{
            .base = logger.Handler.init(level, formatter),
            .file = file,
            .allocator = allocator,
        };
    }

    pub fn handle(self: *FileHandler, record: logger.LogRecord) !void {
        if (@intFromEnum(record.level) >= @intFromEnum(self.base.level)) {
            const log_line = try std.fmt.allocPrint(self.allocator, "[{s}] {s} - {d}: {s}\n", .{
                record.level.toString(),
                record.logger_name,
                record.timestamp,
                record.message,
            });
            defer self.allocator.free(log_line);
            
            _ = try self.file.writeAll(log_line);
        }
    }

    pub fn deinit(self: *FileHandler) void {
        self.file.close();
    }
};

pub const RotatingFileHandler = struct {
    base: FileHandler,
    max_size: u64,
    backup_count: u32,
    current_size: u64,

    pub fn init(allocator: std.mem.Allocator, file_path: []const u8, level: logger.LogLevel, max_size: u64, backup_count: u32) !RotatingFileHandler {
        return RotatingFileHandler{
            .base = try FileHandler.init(allocator, file_path, level),
            .max_size = max_size,
            .backup_count = backup_count,
            .current_size = 0,
        };
    }

    pub fn handle(self: *RotatingFileHandler, record: logger.LogRecord) !void {
        // Check if rotation is needed
        if (self.current_size >= self.max_size) {
            try self.rotate();
        }
        
        try self.base.handle(record);
        self.current_size += record.message.len;
    }

    fn rotate(self: *RotatingFileHandler) !void {
        // Simplified rotation logic
        self.base.file.close();
        self.current_size = 0;
        // Reopen file (in real implementation, would handle backup files)
    }
};
