module TopModule (
    input clk,           // Clock input
    input areset,        // Asynchronous reset input
    input [7:0] d,       // 8-bit data input
    output [7:0] q       // 8-bit data output
);

    // Internal Registers
    reg [7:0] q_reg;     // Register to hold the state of the output

    // Always Block for D Flip-Flops
    always @(posedge clk or posedge areset) begin
        // Asynchronous Reset Logic
        if (areset) begin
            q_reg <= 8'b0;  // Step 3a: Reset q_reg to 0 when areset is high
        end else begin
            // Flip-Flop Operation
            q_reg <= d;     // Step 3b: Update q_reg with the value of d on the rising edge of clk
        end
    end

    // Output Assignment
    assign q = q_reg;      // Step 4: Assign the value of q_reg to the output q

endmodule