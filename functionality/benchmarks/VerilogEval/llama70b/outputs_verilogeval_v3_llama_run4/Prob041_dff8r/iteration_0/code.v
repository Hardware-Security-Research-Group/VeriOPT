// Module Declaration: Step 1
module TopModule(
    input  clk,
    input  reset,
    input  [7:0] d,
    output [7:0] q
);

// D Flip-Flop Instantiation: Step 2
reg [7:0] q_reg;

// D Flip-Flop Connection and Clock and Reset Connection: Step 3 and Step 4
always @(posedge clk or posedge reset) begin
    // Edge-Triggered Behavior: Step 5
    if (reset) begin
        // Active high synchronous reset
        q_reg <= 8'd0;
    end else begin
        // Update output on positive edge of clk
        q_reg <= d;
    end
end

// Output connection
assign q = q_reg;

endmodule