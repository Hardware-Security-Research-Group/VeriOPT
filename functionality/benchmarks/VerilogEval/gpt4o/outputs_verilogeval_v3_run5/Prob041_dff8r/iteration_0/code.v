module TopModule (
    input clk,          // Clock signal
    input reset,        // Reset signal (active high)
    input [7:0] d,      // 8-bit data input
    output [7:0] q      // 8-bit data output
);

// Step 3: Internal Register Declaration
// Declare an 8-bit register to store the state of the D flip-flops
reg [7:0] q_reg;

// Step 4: D Flip-Flop Logic
// Implement an always block triggered by the positive edge of clk
always @(posedge clk) begin
    // Substep 4a: Check if reset is high
    if (reset) begin
        // If reset is high, set q_reg to 8'b0 (reset all flip-flops)
        q_reg <= 8'b0;
    end else begin
        // Substep 4b: If reset is not high, store input d in q_reg
        q_reg <= d;
    end
end

// Step 5: Output Assignment
// Assign the internal register q_reg to the output q
assign q = q_reg;

endmodule