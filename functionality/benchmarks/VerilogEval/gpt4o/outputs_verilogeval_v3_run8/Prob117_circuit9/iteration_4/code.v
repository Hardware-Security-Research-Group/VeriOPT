module TopModule(
    input clk,    // Clock input
    input a,      // Control input
    output reg [2:0] q // 3-bit output
);

// Initialize q_reg to 0 to ensure a known starting state
reg [2:0] q_reg = 3'b000; // Register to hold the current state of q

// Implement the sequential logic
always @(posedge clk) begin
    if (a == 1'b1) begin
        // Fix: Set q_reg to 4 when a is 1
        q_reg <= 3'b100;
    end else begin
        // Fix: Increment q_reg when a is 0
        q_reg <= q_reg + 1'b1;
        
        // Fix: Implement wrap-around logic
        if (q_reg == 3'b110) begin
            q_reg <= 3'b000; // Wrap around to 0 after reaching 6 (3'b110)
        end
    end
end

// Assign the output
assign q = q_reg;

endmodule