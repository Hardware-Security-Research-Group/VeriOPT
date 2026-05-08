module TopModule (
    input clk,          // Step 1: Input port for clock
    input areset,       // Step 1: Input port for active-high asynchronous reset
    input [7:0] d,      // Step 1: Input port for 8-bit data input
    output reg [7:0] q  // Step 1: Output port for 8-bit data output
);

    // Step 2: Internal register to store the current state of the output
    reg [7:0] q_reg;

    // Step 3: Always block for D Flip-Flops with asynchronous reset
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 3: Reset condition - set the register to 0 when areset is high
            q_reg <= 8'b0;
        end else begin
            // Step 3: Normal operation - on positive edge of clk, assign d to q_reg
            q_reg <= d;
        end
    end

    // Step 4: Assign the value of q_reg to the output port q
    assign q = q_reg;

endmodule