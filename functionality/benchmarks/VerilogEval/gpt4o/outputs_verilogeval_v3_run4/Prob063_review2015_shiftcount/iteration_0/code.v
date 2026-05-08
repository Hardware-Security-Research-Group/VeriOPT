module TopModule (
    input clk,           // Clock signal
    input shift_ena,     // Shift enable signal
    input count_ena,     // Count enable signal
    input data,          // Data input for shifting
    output reg [3:0] q   // 4-bit output register
);

// Internal 4-bit register to store shift register/down counter value
reg [3:0] q_reg;

// Always block for sequential logic, triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Shift Operation
    if (shift_ena) begin
        // Shift left by one position and insert 'data' into the MSB
        q_reg <= {q_reg[2:0], data};
    end
    // Step 5: Count Down Operation
    else if (count_ena) begin
        // Decrement the value in q_reg by 1
        q_reg <= q_reg - 1;
    end
end

// Step 6: Output Assignment
assign q = q_reg;

endmodule