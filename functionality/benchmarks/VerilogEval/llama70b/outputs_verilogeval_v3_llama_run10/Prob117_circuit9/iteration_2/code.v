module TopModule(
    input  clk,
    input  a,
    output [2:0] q
);

// Initialize q_reg to 4 when the simulation starts (Fix 1)
reg [2:0] q_reg = 4;

always @(posedge clk) begin
    // Fix 2: Do nothing when a is high
    if (a) begin
        // No action needed
    end else if (q_reg == 3'd7) begin
        // Fix 3: If q_reg has reached 7, set it to 0 (wrap-around)
        q_reg <= 3'd0;
    end else begin
        // Increment q_reg when a is low
        q_reg <= q_reg + 1'd1;
    end
end

// Assign the value of q_reg to the output port q
assign q = q_reg;

endmodule