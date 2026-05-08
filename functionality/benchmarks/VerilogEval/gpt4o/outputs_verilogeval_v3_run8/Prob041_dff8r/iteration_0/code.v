// Module Declaration
module TopModule (
    input wire clk,          // Clock input
    input wire reset,        // Reset input (active high)
    input wire [7:0] d,      // 8-bit data input
    output reg [7:0] q       // 8-bit data output
);

    // Register Declaration
    reg [7:0] q_reg;         // Internal register to hold the state of D flip-flops

    // Implementation of D Flip-Flops with Synchronous Reset
    always @(posedge clk) begin
        // Check for active high reset
        if (reset) begin
            q_reg <= 8'b0;  // Reset the output to zero
        end else begin
            q_reg <= d;     // Load the input data into the register on each positive edge of clk
        end
    end

    // Output Assignment
    assign q = q_reg;        // Assign the value of q_reg to the output q

endmodule