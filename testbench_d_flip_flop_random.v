// Testbench for D-Flip-Flop
module dff_testbench;
  
  // D-Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q;
  
  // Instantiate the D-Flip-Flop module
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10 time units period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    
    // Apply reset again
    #10 reset = 1;
    #10 reset = 0;
    
    // Continue testing
    #20 d = 1;
    #60 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b", $time, clk, reset, d, q);
  end
  
endmodule