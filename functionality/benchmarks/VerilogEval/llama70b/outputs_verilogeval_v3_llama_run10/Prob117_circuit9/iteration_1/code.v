module TopModule(
    input  clk,
    input  a,
    output [2:0] q
);

reg [2:0] q_reg;
reg a_prev;

// Initialize q_reg to 4 when a is high (Fix 1)
always @(posedge clk) begin
    // Store the previous value of a (for edge detection)
    a_prev <= a;

    // Check if a has transitioned from low to high (Fix 2)
    if (a && !a_prev) begin
        // Initialize q_reg to 4 when a transitions from low to high
        q_reg <= 3'd4;
    end else if (!a) begin
        // Check if q_reg has reached 7 (Fix 3)
        if (q_reg == 3'd7) begin
            // If q_reg has reached 7, set it to 0 (wrap-around)
            q_reg <= 3'd0;
        end else begin
            // Increment q_reg when a is low
            q_reg <= q_reg + 1'd1;
        end
    end
end

// Assign the value of q_reg to the output port q
assign q = q_reg;

endmodule