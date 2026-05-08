module TopModule (
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output reg [99:0] q
);

// Step 2: Declare a 100-bit shift register
reg [99:0] shift_reg;

// Step 3: Implement the always block for synchronous operations
always @(posedge clk) begin
    // Step 4: Synchronous Load
    if (load) begin
        // Load the data into the shift register
        shift_reg <= data;
    end
    else begin
        // Step 5: Implement rotation logic based on ena signal
        case (ena)
            2'b01: begin
                // Right Rotation: Rotate the shift_reg to the right by one bit
                shift_reg <= {shift_reg[0], shift_reg[99:1]};
            end
            2'b10: begin
                // Left Rotation: Rotate the shift_reg to the left by one bit
                shift_reg <= {shift_reg[98:0], shift_reg[99]};
            end
            default: begin
                // No Rotation: Keep the shift_reg unchanged
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Step 6: Assign the shift register to the output q
assign q = shift_reg;

endmodule