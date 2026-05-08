module TopModule(
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q
);

// Step 1: Define the internal registers
reg [3:0] q_reg; // 4-bit register to store the current value of the shift register/counter

// Step 2: Implement the clock and reset logic
always @(posedge clk) begin
    // Step 3: Implement the shift register logic
    if (shift_ena && !count_ena) begin
        // Shift the data into the most significant bit of the register q_reg
        // Fix: Prioritize the shift operation when both shift_ena and count_ena are 1
        q_reg <= {data, q_reg[3:1]};
    end
    // Step 4: Implement the down counter logic
    else if (count_ena && !shift_ena) begin
        // Decrement the value in the register q_reg
        // Fix: Check if q_reg is not equal to 0 before decrementing it
        if (q_reg != 0) begin
            q_reg <= q_reg - 1;
        end
    end
    // Fix: Handle the case where both shift_ena and count_ena are 1
    else if (shift_ena && count_ena) begin
        // In this case, we will prioritize the shift operation
        q_reg <= {data, q_reg[3:1]};
    end
end

// Step 5: Assign the output
assign q = q_reg;

// Step 6: Initialize the register q_reg to 0
initial begin
    // Fix: Initialize q_reg to 0
    q_reg <= 4'd0;
end

endmodule