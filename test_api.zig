const std = @import("std");

test "arraylist api test" {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var list = std.ArrayList(u8){};
    defer list.deinit(allocator);
    
    try list.append(allocator, 42);
    try std.testing.expect(list.items.len == 1);
}
