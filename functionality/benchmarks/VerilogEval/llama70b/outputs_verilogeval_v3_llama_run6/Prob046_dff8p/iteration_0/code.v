// Step 1: Module Declaration
module TopModule(
    input clk,
    input reset,
    input [7:0] d,
    output [7:0] q
);

// Step 2: Internal Signal Declaration
reg [7:0] q_reg; // Register to hold the output of the flip-flops

// Step 3: D Flip-Flop Implementation
// Implement 8 D flip-flops with active high synchronous reset
// Each flip-flop should be triggered by the negative edge of the clk signal
always @(negedge clk or posedge reset) begin
    // Step 4: Reset Logic
    // When the reset signal is high, the output of all flip-flops should be set to the reset value (0x34)
    if (reset) begin
        q_reg <= 8'h34; // Reset value is 0x34
    end else begin
        // Step 3 (continued): D Flip-Flop Implementation
        // Update the output of each flip-flop based on the input d
        q_reg <= d;
    end
end

// Step 5: Assign Output
// Assign the output of the flip-flops to the output port q
assign q = q_reg;

endmodule