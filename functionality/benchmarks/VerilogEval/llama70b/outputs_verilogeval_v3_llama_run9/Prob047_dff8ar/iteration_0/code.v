// Step 1: Define the module interface
module TopModule(
    input  clk,      // clock signal
    input  areset,   // asynchronous reset signal
    input  [7:0] d,  // 8-bit input data
    output [7:0] q   // 8-bit output data
);

// Step 2: Define the D flip-flops
reg [7:0] q_reg;  // register to hold the output of the D flip-flops

// Step 3: Implement the D flip-flop logic
always @(posedge clk or negedge areset) begin
    // Step 3a: Check for asynchronous reset condition
    if (!areset) begin
        // Step 3b: Reset the output of the D flip-flop to 0
        q_reg <= 8'd0;
    end else begin
        // Step 3c: Define the clocked behavior of the D flip-flop
        q_reg <= d;
    end
end

// Step 4: Instantiate the D flip-flops (not needed explicitly, handled in always block)
// Step 5: Define the output assignment
assign q = q_reg;  // assign the output of the D flip-flop to the output port q

endmodule