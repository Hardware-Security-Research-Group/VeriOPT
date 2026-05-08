module TopModule(
    input  clk,
    input  a,
    output [2:0] q
);

// Initialize q_reg to 4 (Fix 1)
reg [2:0] q_reg = 4;

always @(posedge clk) begin
    // Fix 2: Reset q_reg to 4 when a is high
    if (a) begin
        q_reg <= 4;
    end else begin
        // Fix 3: Increment q_reg when a is low
        if (q_reg == 3'd7) begin
            // Fix 4: Wrap-around logic for q_reg
            q_reg <= 3'd0;
        end else begin
            q_reg <= q_reg + 1'd1;
        end
    end
end

// Assign the value of q_reg to the output port q
assign q = q_reg;

endmodule