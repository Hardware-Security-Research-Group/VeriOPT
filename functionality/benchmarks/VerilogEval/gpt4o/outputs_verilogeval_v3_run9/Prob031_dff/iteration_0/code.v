module TopModule (
    input clk,    // Clock input
    input d,      // Data input
    output reg q  // Output q (must be a reg type for sequential logic)
);

// Step 3: Always block for sequential logic
// This block is triggered on the positive edge of the clock signal
always @(posedge clk) begin
    // Step 3: Assign the value of the input 'd' to the output 'q'
    q <= d; // Implementing the D flip-flop behavior
end

endmodule