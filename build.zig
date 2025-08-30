const std = @import("std");

pub fn build(b: *std.Build) void {
    // Basic build configuration
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Test steps using system commands (bypass build system issues)
    const test_step = b.step("test", "Run all tests");
    
    const test_logger_step = b.step("test-logger", "Run logger tests");
    const logger_test_cmd = b.addSystemCommand(&[_][]const u8{ "zig", "test", "src/logger.zig" });
    test_logger_step.dependOn(&logger_test_cmd.step);
    test_step.dependOn(&logger_test_cmd.step);

    const test_handlers_step = b.step("test-handlers", "Run handlers tests");  
    const handlers_test_cmd = b.addSystemCommand(&[_][]const u8{ "zig", "test", "src/handlers.zig" });
    test_handlers_step.dependOn(&handlers_test_cmd.step);
    test_step.dependOn(&handlers_test_cmd.step);

    const test_filters_step = b.step("test-filters", "Run filters tests");
    const filters_test_cmd = b.addSystemCommand(&[_][]const u8{ "zig", "test", "src/filters.zig" });
    test_filters_step.dependOn(&filters_test_cmd.step);
    test_step.dependOn(&filters_test_cmd.step);

    // Run example step
    const run_step = b.step("run", "Run the example");
    const run_example_cmd = b.addSystemCommand(&[_][]const u8{ "zig", "run", "example.zig" });
    run_step.dependOn(&run_example_cmd.step);

    _ = target;
    _ = optimize;
}
