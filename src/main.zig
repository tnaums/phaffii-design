const std = @import("std");
const fasta = @import("fasta");

const PREFIX = "AGAAAAGAGAGGCTGAAGCTCATCACCATCATCATCACCACCACGAAAATTTGTACTTTCAA";
const SUFFIX = "TAATCTAGAACAAAAACTCATC";

const PLASMID_PREFIX = "AGATCTAACATCCAAAGACGAAAGGTTGAATGAAACCTTTTTGCCATCCGACATCCACAGGTCCATTCTCACACATAAGTGCCAAACGCAACAGGAGGGGATACACTAGCAGCAGACCGTTGCAAACGCAGGACCTCCACTCCTCTTCTCCTCAACACCCACTTTTGCCATCGAAAAACCAGCCCAGTTATTGGGCTTGATTGGAGCTCGCTCATTCCAATTCCTTCTATTAGGCTACTAACACCATGACTTTATTAGCCTGTCTATCCTGGCCCCCCTGGCGAGGTTCATGTTTGTTTATTTCCGAATGCAACAAGCTCCGCATTACACCCGAACATCACTCCAGATGAGGGCTTTCTGAGTGTGGGGTCAAATAGTTTCATGTTCCCCAAATGGCCCAAAACTGACAGTTTAAACGCTGTCTTGGAACCTAATATGACAAAAGCGTGATCTCATCCAAGATGAACTAAGTTTGGTTCGTTGAAATGCTAACGGCCAGTTGGTCAAAAAGAAACTTCCAAAAGTCGGCATACCGTTTGTCTTGTTTGGTATTGATTGACGAATGCTCAAAAATAATCTCATTAATGCTTAGCGCAGTCTCTCTATCGCTTCTGAACCCCGGTGCACCTGTGCCGAAACGCAAATGGGGAAACACCCGCTTTTTGGATGATTATGCATTGTCTCCACATTGTATGCTTCCAAGATTCTGGTGGGAATACTGCTGATAGCCTAACGTTCATGATCAAAATTTAACTGTTCTAACCCCTACTTGACAGCAATATATAAACAGAAGGAAGCTGCCCTGTCTTAAACCTTTTTTTTTATCATCATTATTAGCTTACTTTCATAATTGCGACTGGTTCCAATTGACAAGCTTTTGATTTTAACGACTTTTAACGACAACTTGAGAAGATCAAAAAACAACTAATTATTCGAAACGATGAGATTTCCTTCAATTTTTACTGCTGTTTTATTCGCAGCATCCTCCGCATTAGCTGCTCCAGTCAACACTACAACAGAAGATGAAACGGCACAAATTCCGGCTGAAGCTGTCATCGGTTACTCAGATTTAGAAGGGGATTTCGATGTTGCTGTTTTGCCATTTTCCAACAGCACAAATAACGGGTTATTGTTTATAAATACTACTATTGCCAGCATTGCTGCTAAAGAAGAAGGGGTATCTCTCG";

const PLASMID_SUFFIX = "TCAGAAGAGGATCTGAATAGCGCCGTCGACCATCATCATCATCATCATTGAGTTTGTAGCCTTAGACATGACTGTTCCTCAGTTCAAGTTGGGCACTTACGAGAAGACCGGTCTTGCTAGATTCTAATCAAGAGGATGTCAGAATGCCATTTGCCTGAGAGATGCAGGCTTCATTTTTGATACTTTTTTATTTGTAACCTATATAGTATAGGATTTTTTTTGTCATTTTGTTTCTTCTCGTACGAGCTTGCTCCTGATCAGCCTATCTCGCAGCTGATGAATATCTTGTGGTAGGGGTTTGGGAAAATCATTCGAGTTTGATGTTTTTCTTGGTATTTCCCACTCCTCTTCAGAGTACAGAAGATTAAGTGAGACCTTCGTTTGTGCGGATCCCCCACACACCATAGCTTCAAAATGTTTCTACTCCTTTTTTACTCTTCCAGATTTTCTCGGACTCCGCGCATCGCCGTACCACTTCAAAACACCCAAGCACAGCATACTAAATTTTCCCTCTTTCTTCCTCTAGGGTGTCGTTAATTACCCGTACTAAAGGTTTGGAAAAGAAAAAAGAGACCGCCTCGTTTCTTTTTCTTCGTCGAAAAAGGCAATAAAAATTTTTATCACGTTTCTTTTTCTTGAAATTTTTTTTTTTAGTTTTTTTCTCTTTCAGTGACCTCCATTGATATTTAAGTTAATAAACGGTCTTCAATTTCTCAAGTTTCAGTTTCATTTTTCTTGTTCTATTACAACTTTTTTTACTTCTTGTTCATTAGAAAGAAAGCATAGCAATCTAATCTAAGGGGCGGTGTTGACAATTAATCATCGGCATAGTATATCGGCATAGTATAATACGACAAGGTGAGGAACTAAACCATGGCCAAGTTGACCAGTGCCGTTCCGGTGCTCACCGCGCGCGACGTCGCCGGAGCGGTCGAGTTCTGGACCGACCGGCTCGGGTTCTCCCGGGACTTCGTGGAGGACGACTTCGCCGGTGTGGTCCGGGACGACGTGACCCTGTTCATCAGCGCGGTCCAGGACCAGGTGGTGCCGGACAACACCCTGGCCTGGGTGTGGGTGCGCGGCCTGGACGAGCTGTACGCCGAGTGGTCGGAGGTCGTGTCCACGAACTTCCGGGACGCCTCCGGGCCGGCCATGACCGAGATCGGCGAGCAGCCGTGGGGGCGGGAGTTCGCCCTGCGCGACCCGGCCGGCAACTGCGTGCACTTCGTGGCCGAGGAGCAGGACTGACACGTCCGACGGCGGCCCACGGGTCCCAGGCCTCGGAGATCCGTCCCCCTTTTCCTTTGTCGATATCATGTAATTAGTTATGTCACGCTTACATTCACGCCCTCCCCCCACATCCGCTCTAACCGAAAAGGAAGGAGTTAGACAACCTGAAGTCTAGGTCCCTATTTATTTTTTTATAGTTATGTTAGTATTAAGAACGTTATTTATATTTCAAATTTTTCTTTTTTTTCTGTACAGACGCGTGTACGCATGTAACATTATACTGAAAACCTTGCTTGAGAAGGTTTTGGGACGCTCGAAGGCTTTAATTTGCAAGCTGGAGACCAACATGTGAGCAAAAGGCCAGCAAAAGGCCAGGAACCGTAAAAAGGCCGCGTTGCTGGCGTTTTTCCATAGGCTCCGCCCCCCTGACGAGCATCACAAAAATCGACGCTCAAGTCAGAGGTGGCGAAACCCGACAGGACTATAAAGATACCAGGCGTTTCCCCCTGGAAGCTCCCTCGTGCGCTCTCCTGTTCCGACCCTGCCGCTTACCGGATACCTGTCCGCCTTTCTCCCTTCGGGAAGCGTGGCGCTTTCTCAATGCTCACGCTGTAGGTATCTCAGTTCGGTGTAGGTCGTTCGCTCCAAGCTGGGCTGTGTGCACGAACCCCCCGTTCAGCCCGACCGCTGCGCCTTATCCGGTAACTATCGTCTTGAGTCCAACCCGGTAAGACACGACTTATCGCCACTGGCAGCAGCCACTGGTAACAGGATTAGCAGAGCGAGGTATGTAGGCGGTGCTACAGAGTTCTTGAAGTGGTGGCCTAACTACGGCTACACTAGAAGGACAGTATTTGGTATCTGCGCTCTGCTGAAGCCAGTTACCTTCGGAAAAAGAGTTGGTAGCTCTTGATCCGGCAAACAAACCACCGCTGGTAGCGGTGGTTTTTTTGTTTGCAAGCAGCAGATTACGCGCAGAAAAAAAGGATCTCAAGAAGATCCTTTGATCTTTTCTACGGGGTCTGACGCTCAGTGGAACGAAAACTCACGTTAAGGGATTTTGGTCATGAGATC";

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.gpa;

    var buffer: [1024]u8 = undefined;
    var stdout_impl = std.Io.File.stdout().writer(io, &buffer);
    const stdout = &stdout_impl.interface;

    var outfile_buffer: [1024]u8 = undefined;
    var outfile_file = try std.Io.Dir.cwd().createFile(io, "output/synthetics.fa", .{});
    var outfile_impl = outfile_file.writer(io, &outfile_buffer);
    const outfile = &outfile_impl.interface;

    const input_file = try std.Io.Dir.cwd().openFile(io, "input/idt.csv", .{});
    defer input_file.close(io);

    var input_buffer: [1024 * 4]u8 = undefined;
    var reader = input_file.reader(io, &input_buffer);
    
    while (try reader.interface.takeDelimiter('\n')) |line| {
        if (line[0] == 'O') continue;

        var fields = std.mem.splitScalar(u8, line, ',');
        _ = fields.next().?;
        _ = fields.next().?;
        _ = fields.next().?;
        _ = fields.next().?;

        const name = fields.next().?;
        const root_name = try std.fmt.allocPrint(allocator, "{s}", .{name[0..7]});
        defer allocator.free(root_name);
        const synthetic_name = try std.fmt.allocPrint(allocator, "{s}_synthetic", .{name[0..7]});
        defer allocator.free(synthetic_name);
        const sindex = std.mem.indexOf(u8, name, "|synthetic").?;
        const plasmid_name = try std.fmt.allocPrint(allocator, "{s}", .{name[0..sindex]});
        defer allocator.free(plasmid_name);
        
        const sequence = fields.next().?;
        const synthetic_sequence = try std.fmt.allocPrint(allocator, "{s}{s}{s}", .{ PREFIX, sequence, SUFFIX });
        defer allocator.free(synthetic_sequence);        
        const plasmid_sequence = try std.fmt.allocPrint(allocator, "{s}{s}{s}{s}{s}", .{ PLASMID_PREFIX, PREFIX, sequence, SUFFIX, PLASMID_SUFFIX });
        defer allocator.free(plasmid_sequence);

        
        var synthetic_struct = try fasta.DNA.init(allocator, synthetic_name, synthetic_sequence);
        defer synthetic_struct.deinit(allocator);

        var plasmid_struct = try fasta.DNA.init(allocator, plasmid_name, plasmid_sequence);
        defer plasmid_struct.deinit(allocator);
        
        try stdout.print("{f}\n", .{synthetic_struct});
        try outfile.print("{f}", .{synthetic_struct});
        try outfile.flush();
        try stdout.print("{f}\n", .{plasmid_struct});
        try stdout.flush();

        const new_dir = try std.fmt.allocPrint(allocator, "output/{s}", .{root_name});
        defer allocator.free(new_dir);
        try std.Io.Dir.cwd().createDirPath(io, new_dir);

        const new_file = try std.fmt.allocPrint(allocator, "output/{s}/{s}.fa", .{ root_name, root_name });
        defer allocator.free(new_file);
        const plasmid_file = try std.Io.Dir.cwd().createFile(io, new_file, .{});
        defer plasmid_file.close(io);

        const synthetic_file_name = try std.fmt.allocPrint(allocator, "output/{s}/{s}_synthetic.fa", .{ root_name, root_name });
        defer allocator.free(synthetic_file_name);
        const synthetic_file = try std.Io.Dir.cwd().createFile(io, synthetic_file_name, .{});
        defer synthetic_file.close(io);


     
        var plasmid_buffer: [1024]u8 = undefined;
        var plasmid_file_impl = plasmid_file.writer(io, &plasmid_buffer);
        const plasmid_outfile = &plasmid_file_impl.interface;
        try plasmid_outfile.print("{f}", .{plasmid_struct});
        try plasmid_outfile.flush();

        var synthetic_buffer: [1024]u8 = undefined;
        var synthetic_file_impl = synthetic_file.writer(io, &synthetic_buffer);
        const synthetic_outfile = &synthetic_file_impl.interface;
        try synthetic_outfile.print("{f}", .{synthetic_struct});
        try synthetic_outfile.flush();
        try runRemap(io, allocator, new_file);        

    }
    
}

fn runRemap(io: std.Io, allocator: std.mem.Allocator, infile: []const u8) !void {
    std.debug.print("infile: {s}\n", .{infile});
    const outfile = try std.fmt.allocPrint(allocator, "{s}.remap", .{infile[0..infile.len - 3]});
    defer allocator.free(outfile);
    std.debug.print("outfile: {s}\n", .{outfile});
//    const argv1 = [_][]const u8{ "remap", "-enzymes", "all", "-sitelen", "8", "-single", "true", "-frame", "2", "-outfile", outfile, infile};
    //    std.debug.print("argv1: {any}\n", .{argv1});
//    const argv1 = [_][]const u8{ "touch", outfile };
    const argv1 = [_][]const u8{ "remap", "-outfile", outfile, "-enzymes", "all", "-sitelen", "8", "-frame", "2", "-single", "true", infile };
    const proc1 = try std.process.run(
        allocator,
        io,
        .{ .argv = &argv1 },
    );
    defer allocator.free(proc1.stdout);
    defer allocator.free(proc1.stderr);

        switch (proc1.term) {
            .exited => |eCode| {
                if (eCode != 0) {
                    std.debug.print(
                        "P1 did not exit cleanly with code {}\n",
                        .{eCode},
                    );
                    std.debug.print(
                        "stderr: {s}\n",
                        .{proc1.stderr},
                    );
                } else {
                    std.debug.print(
                        "remap exited cleanly with code {}\n",
                        .{eCode},
                    );
                }
            },
            .signal => {
                std.debug.print("P1 was killed by a signal.\n", .{});
            },
            .stopped => {
                std.debug.print("P1 was stopped.\n", .{});
            },
            .unknown => {
                std.debug.print("P1 terminated: unknown status.\n", .{});
            },
        }
        return;    
}
