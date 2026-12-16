const std = @import("std");

const PREFIX = "ACG";
const SUFFIX = "TAATCTAGA";

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    // Open the input file
    const input_file = try std.Io.Dir.cwd().openFile(io, "input/idt.csv", .{});
    defer input_file.close(io);

    var input_buffer: [1024 * 4]u8 = undefined;
    var reader = input_file.reader(io, &input_buffer);

    // [0] Optimization Type, [1]Product, [2]Species, [3]Restriction Sites to Avoid, [4]Name, [5]Full Sequence, [6]5' Prefix, [7]Optimized Sequence, [8]3' Suffix
    
    while (try reader.interface.takeDelimiter('\n')) |line| {
        if (line[0] == 'O') continue;

        var fields = std.mem.splitScalar(u8, line, ',');
        _ = fields.next().?;
        _ = fields.next().?;
        _ = fields.next().?;
        _ = fields.next().?;
        const name = fields.next().?;
        const sequence = fields.next().?;
        std.debug.print("name: {s}\n", .{name});
        std.debug.print("sequence: {s}\n", .{sequence});
        std.debug.print("----------------------------------------\n", .{});
    }

        // read coding sequence from file

        // add linkers to each end

        // create a DNA

        // print it to output file
    
}
