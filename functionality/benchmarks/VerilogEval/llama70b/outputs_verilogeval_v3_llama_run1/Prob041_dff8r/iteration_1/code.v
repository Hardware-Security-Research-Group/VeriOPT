// Step 1: Declare the module and its ports
module TopModule(
    input clk, // clock signal
    input reset, // reset signal
    input [7:0] d, // 8-bit input port
    output [7:0] q // 8-bit output port
);

// Step 2: Define the D flip-flop logic
// We will use a reg to store the output of each DFF
reg [7:0] q_reg;

// Step 3: Instantiate the D flip-flops
// We will use a single always block to update all 8 DFFs
always @(posedge clk) begin
    // Step 4: Add reset logic
    // Reset all DFFs to zero when reset is high and clock is positive edge
    // FIX: Changed the sensitivity list to only posedge clk to make the reset synchronous
    if (reset) begin
        // Reset all 8 bits to zero
        q_reg <= 8'd0;
    end else begin
        // Update each DFF with the corresponding input bit
        q_reg <= d;
    end
end

// Step 5: Finalize the module
// Assign the output of the DFFs to the output port
assign q = q_reg;

endmodule