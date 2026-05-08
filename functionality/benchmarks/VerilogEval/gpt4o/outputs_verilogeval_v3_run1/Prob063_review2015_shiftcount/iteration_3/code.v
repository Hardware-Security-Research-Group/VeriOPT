module TopModule (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q  // 4-bit output
);

// Register to hold the current value of the shift register/down counter
reg [3:0] q_reg;

// Fix: Initialize q_reg to match the expected initial state
initial q_reg = 4'b0000;

// Step 3: Implement the sequential logic
always @(posedge clk) begin
    // Fix: Handle both control signals explicitly
    if (shift_ena && count_ena) begin
        // Define behavior when both are high, or prioritize one
        // For example, ignore both to prevent conflicts
        q_reg <= q_reg;  // Retain current state
    end
    else if (shift_ena) begin
        // Shift the data input into the MSB of q_reg
        q_reg <= {data, q_reg[3:1]};
    end
    else if (count_ena) begin
        // Decrement the value in q_reg with underflow protection
        if (q_reg > 0) begin
            q_reg <= q_reg - 1;
        end
    end
end

// Step 4: Assign the output
assign q = q_reg;

endmodule