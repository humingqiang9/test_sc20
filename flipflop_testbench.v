// Testbench for D Flip-Flop
`timescale 1ns/1ps

module flipflop_testbench;

    // D Flip-Flop inputs and outputs
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D Flip-Flop (assuming a simple positive-edge triggered DFF with async reset)
    d_flipflop dff_inst (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Wait for a few clock cycles with reset active
        #15;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test different input patterns
        // Test 1: D = 1
        d = 1;
        #20;  // Wait for 2 clock cycles
        
        // Test 2: D = 0
        d = 0;
        #20;  // Wait for 2 clock cycles
        
        // Test 3: Toggle D
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        
        // Test 4: Reset during operation
        reset = 1;
        #15;
        reset = 0;
        #20;
        
        // End simulation
        $display("Simulation completed at time %t", $time);
        $finish;
    end

    // Monitor important signals
    initial begin
        $monitor("Time: %t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule

// Simple positive-edge triggered D Flip-Flop with asynchronous reset
module d_flipflop (
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule