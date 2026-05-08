// Module Declaration: Step 1
module TopModule(
    input  clk,
    input  reset,
    input  [7:0] d,
    output [7:0] q
);

// D Flip-Flop Instantiation: Step 2
reg [7:0] q_reg;

// Fix: Changed sensitivity list to @(posedge clk) to ensure synchronous reset
// Fix: Added reset condition to the always block to reset q_reg to 0 when reset is high
always @(posedge clk) begin
    // Fix: Reset q_reg to 0 when reset is high
    if (reset) begin
        q_reg <= 8'd0;
    end else begin
        // Update q_reg with input d when reset is low
        q_reg <= d;
    end
end

// Output connection
assign q = q_reg;

endmodule