module TopModule (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q  // 4-bit output
);

// Register to hold the current value of the shift register/down counter
reg [3:0] q_reg;

// Fix: Initialize q_reg to zero
initial q_reg = 4'b0000;

// Step 3: Implement the sequential logic
always @(posedge clk) begin
    // Check if shift_ena is 1 to perform shift operation
    if (shift_ena) begin
        // Shift the data input into the MSB of q_reg
        q_reg <= {data, q_reg[3:1]};
    end
    // Check if count_ena is 1 to perform count operation
    else if (count_ena) begin
        // Decrement the value in q_reg
        q_reg <= q_reg - 1;
    end
    // Fix: Explicitly handle both signals low
    else begin
        q_reg <= q_reg;  // Retain the current state
    end
end

// Step 4: Assign the output
assign q = q_reg;

endmodule