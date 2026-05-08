module TopModule (
    input clk,              // Clock signal
    input reset,            // Reset signal
    input [7:0] d,          // 8-bit input data
    output reg [7:0] q      // 8-bit output data
);

// Parameter for reset value
parameter RESET_VALUE = 8'h34;

// Step 2: Register Declaration
// Register to hold the output state of the flip-flops
reg [7:0] q_reg;

// Step 3: Always Block for D Flip-Flops
// Triggered on the negative edge of the clock
always @(negedge clk) begin
    if (reset) begin
        // Synchronous Reset: Set q_reg to RESET_VALUE when reset is active
        q_reg <= RESET_VALUE;
    end else begin
        // Normal operation: q_reg follows input d
        q_reg <= d;
    end
end

// Step 4: Output Assignment
// Assign q_reg to output q
assign q = q_reg;

endmodule