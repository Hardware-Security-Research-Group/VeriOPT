module TopModule (
    input clk,    // Clock input
    input d,      // Data input for the D flip-flop
    output reg q  // Output of the D flip-flop
);

// Step 2: Declare a 1-bit register to hold the state of the D flip-flop
reg q_reg;

// Step 3: Always block for sequential logic
always @(posedge clk) begin
    // Step 4: D Flip-Flop logic - Capture the input 'd' at the rising edge of 'clk'
    q_reg <= d;
end

// Step 5: Output assignment - Assign the state of the flip-flop to 'q'
assign q = q_reg;

endmodule