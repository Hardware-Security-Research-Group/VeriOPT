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
    // Fix: Decide on behavior when both signals are high
    // If behavior is undefined, choose a sensible default, such as retaining the current state
    if (shift_ena && count_ena) begin
        q_reg <= q_reg;  // Retain current state or choose expected behavior
    end
    else if (shift_ena) begin
        // Shift the data input into the MSB of q_reg
        q_reg <= {data, q_reg[3:1]};
    end
    else if (count_ena) begin
        // Decrement the value in q_reg, allowing wrap-around
        q_reg <= q_reg - 1;
    end
end

// Step 4: Assign the output
assign q = q_reg;

endmodule