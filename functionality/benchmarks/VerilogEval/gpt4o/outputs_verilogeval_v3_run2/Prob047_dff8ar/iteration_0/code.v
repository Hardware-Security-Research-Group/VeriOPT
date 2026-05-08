module TopModule (
    input clk,              // Clock input
    input areset,           // Asynchronous reset input (active high)
    input [7:0] d,          // 8-bit data input
    output reg [7:0] q      // 8-bit data output
);

    // Step 3: Always Block for D Flip-Flops
    // This always block is sensitive to the positive edge of clk or the positive edge of areset
    always @(posedge clk or posedge areset) begin
        // Substep 3a: Check if areset is high
        if (areset) begin
            // If areset is high, set q to 8'h00 (reset state)
            q <= 8'h00;
        end else begin
            // Substep 3b: On the positive edge of clk, update q with the value of d
            q <= d;
        end
    end

    // Step 4: Assign Output
    // The output q is directly assigned from the register q
    // This step is implicit as the output is driven by the register q

endmodule