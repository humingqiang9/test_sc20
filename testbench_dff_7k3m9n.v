// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_dff;

    // Declare signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Test reset again
        #10 reset = 1;
        #10 reset = 0;
        #10 d = 1;
        
        // More tests
        #20 d = 0;
        #20 d = 1;
        
        // End simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
                 $time, reset, d, q, q_bar);
    end

    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("d_flipflop_test.vcd");
        $dumpvars(0, testbench_dff);
    end

endmodule