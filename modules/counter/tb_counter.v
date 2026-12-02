`timescale 1ns/1ps

module tb_counter;

    // cables
    reg clk = 0;
    reg reset;
    wire [3:0] q;

    counter dut (.clk(clk), .reset(reset), .q(q));

    always #5 clk = ~clk;

    // GTKWave
    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, tb_counter);
    end

    // Test
    initial begin
        //reset
        reset = 1;
        @(posedge clk); #1;
        if (q !== 0) $display("FAIL: reset sonrasi q=%0d", q);

        //wait 3 clock
        reset = 0;
        repeat (3) @(posedge clk); #1;
        if (q !== 3) $display("FAIL: 3 clock sonra q=%0d", q);

        //and 7 more
        repeat (7) @(posedge clk); #1;
        if (q !== 0) $display("FAIL: 10 clock sonra q=%0d", q);

        $display("Test bitti");
        $finish;
    end

endmodule