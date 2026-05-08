module TopModule(
    input  clk,
    input  load,
    input  ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration above)

// Step 2: Define the internal signals and registers
reg [63:0] q_reg; // Internal 64-bit register to store the current value of the shift register
// No other internal signals are needed in this case

// Step 3: Implement the load logic
// Check if the load signal is active high
always @(posedge clk) begin
    if (load) begin
        // If load is high, load the data input into the q_reg register
        q_reg <= data;
    end else if (ena) begin
        // Step 4: Implement the shift logic
        // Check the value of amount to determine the shift direction and amount
        case (amount)
            2'b00: begin
                // If amount is 2'b00, shift q_reg left by 1 bit
                q_reg <= {q_reg[62:0], 1'b0};
            end
            2'b01: begin
                // If amount is 2'b01, shift q_reg left by 8 bits
                q_reg <= {q_reg[55:0], 8'b0};
            end
            2'b10: begin
                // If amount is 2'b10, shift q_reg right by 1 bit (arithmetic right shift)
                // Step 5: Implement the arithmetic right shift logic
                // Fill the most significant bits with the sign bit (bit 63) of the q_reg register
                q_reg <= {q_reg[63], q_reg[63:1]};
            end
            2'b11: begin
                // If amount is 2'b11, shift q_reg right by 8 bits (arithmetic right shift)
                // Step 5: Implement the arithmetic right shift logic
                // Fill the most significant bits with the sign bit (bit 63) of the q_reg register
                q_reg <= {8{q_reg[63]}, q_reg[63:8]};
            end
            default: begin
                // Handle any unexpected values of amount
                q_reg <= q_reg; // Do not change the value of q_reg
            end
        endcase
    end else begin
        // If ena is low, do not shift the q_reg register
        // Step 3: Implement the load logic
        // If load is low and ena is low, do not change the value of q_reg
        q_reg <= q_reg;
    end
end

// Step 6: Assign the output
// Assign the value of q_reg to the output q
// This can be done directly in the above always block, so no additional always block is needed
// q <= q_reg;

// However, to make the code more explicit, we can use a separate always block to assign the output
// This is not necessary, but it makes the code more readable
always @(posedge clk) begin
    // Step 6: Assign the output
    q <= q_reg;
end

// Step 7: Implement the clock edge detection
// This is already done in the above always blocks using the posedge keyword

endmodule