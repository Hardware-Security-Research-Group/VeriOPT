module TopModule (
    input wire clk,         // Clock signal
    input wire reset,       // Active high synchronous reset
    input wire [7:0] d,     // 8-bit input data
    output reg [7:0] q      // 8-bit output data
);

// Step 2: Register Declaration
// Declare an 8-bit register to store the D flip-flop outputs
reg [7:0] q_reg;

// Step 3: Always Block for D Flip-Flops
// Triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Synchronous Reset Logic
    if (reset) begin
        q_reg <= 8'b0; // Set q_reg to 0 when reset is high
    end else begin
        // Step 5: Data Transfer Logic
        q_reg <= d; // Transfer input data d to q_reg
    end
end

// Step 6: Assign Output
// Assign the value of q_reg to the output q
assign q = q_reg;

endmodule