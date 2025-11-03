// Testbench for D Flip-Flop
`timescale 1ns/1ps

module test_d_flipflop;

    // Testbench signals
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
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
        $display("Time: %0t - Reset applied, q = %b", $time, q);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t - Reset released, q = %b", $time, q);
        
        // Test data input
        d = 1;
        #20;
        $display("Time: %0t - d = 1, q = %b", $time, q);
        
        d = 0;
        #20;
        $display("Time: %0t - d = 0, q = %b", $time, q);
        
        d = 1;
        #20;
        $display("Time: %0t - d = 1, q = %b", $time, q);
        
        // Test reset functionality
        reset = 1;
        #10;
        $display("Time: %0t - Reset applied again, q = %b", $time, q);
        
        reset = 0;
        #10;
        $display("Time: %0t - Reset released, q = %b", $time, q);
        
        // Finish simulation
        #50;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | clk: %b | reset: %b | d: %b | q: %b", $time, clk, reset, d, q);
    end

endmodule