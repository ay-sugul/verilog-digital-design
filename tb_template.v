// Testbench template
// 1. Copy this file into modules/<name>/ and rename it to tb_<name>.v
// 2. Change every counter and fill in the TODO parts
// 3. Run: iverilog -g2012 -o sim.vvp tb_<name>.v <name>.v && vvp sim.vvp
`timescale 1ns/1ps

module tb_counter;

    // ---------- Signals ----------
    reg clk = 0;
    reg reset;
    // TODO: declare the DUT's inputs as reg, outputs as wire
    // reg  [3:0] in;
    // wire [3:0] out;

    // ---------- DUT (Device Under Test) ----------
    // TODO: instantiate your module
    // counter dut (.clk(clk), .reset(reset), .in(in), .out(out));

    // ---------- Clock: 10 ns period ----------
    always #5 clk = ~clk;

    // ---------- Waveform file (opened with GTKWave) ----------
    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, tb_counter);
    end

    // ---------- Checking helper ----------
    integer errors = 0;

    task check(input [63:0] got, input [63:0] expected, input [255:0] what);
        begin
            if (got !== expected) begin
                $display("FAIL: %0s  got=%0d expected=%0d  (t=%0t)", what, got, expected, $time);
                errors = errors + 1;
            end
        end
    endtask

    // ---------- Test scenario ----------
    initial begin
        reset = 1;
        @(posedge clk); #1;
        reset = 0;

        // TODO: apply inputs, wait for a clock edge, check the output
        // Example pattern:
        //   in = 4'd3;
        //   @(posedge clk); #1;
        //   check(out, 4'd3, "out after loading 3");

        // ---------- Result ----------
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $fatal(1, "%0d TEST(S) FAILED", errors);
        $finish;
    end

endmodule
