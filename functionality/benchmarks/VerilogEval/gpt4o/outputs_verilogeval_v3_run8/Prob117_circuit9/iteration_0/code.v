module TopModule(
    input clk,    // Clock input
    input a,      // Control input
    output reg [2:0] q // 3-bit output
);

// Step 2: Declare necessary registers
reg [2:0] q_reg; // Register to hold the current state of q

// Step 3: Implement the sequential logic
always @(posedge clk) begin
    // Step 4: Implement control logic for q
    if (a == 1'b1) begin
        // When a is 1, hold the value of q_reg
        q_reg <= q_reg;
    end else begin
        // When a is 0, increment q_reg
        q_reg <= q_reg + 1'b1;
    end
    
    // Step 5: Implement wrap-around logic
    if (q_reg == 3'b111) begin
        q_reg <= 3'b000; // Wrap around to 0 after reaching 7 (3'b111)
    end
end

// Step 6: Assign the output
assign q = q_reg;

endmodule