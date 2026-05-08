module TopModule (
    input clk,    // Step 2: Define input port 'clk'
    input d,      // Step 2: Define input port 'd'
    output reg q  // Step 2: Define output port 'q' as a register to store state
);

// Step 4: Implement D Flip-Flop Logic
always @(posedge clk) begin
    q <= d;  // On the positive edge of 'clk', assign the value of 'd' to 'q'
end

endmodule  // Step 5: End of module