module TopModule(
    input clk,          // Clock input
    input reset,        // Active high synchronous reset
    input [7:0] d,      // 8-bit input
    output reg [7:0] q  // 8-bit output
);

    // Register Declaration
    reg [7:0] q_reg;

    // D Flip-Flops with Active High Synchronous Reset and Negative Edge Clock Trigger
    always @(negedge clk) begin
        // Synchronous Reset Logic
        if (reset) begin
            // If reset is high, set q_reg to 0x34
            q_reg <= 8'h34;
        end else begin
            // Otherwise, load the input d into q_reg
            q_reg <= d;
        end
    end

    // Output Assignment
    assign q = q_reg;

endmodule