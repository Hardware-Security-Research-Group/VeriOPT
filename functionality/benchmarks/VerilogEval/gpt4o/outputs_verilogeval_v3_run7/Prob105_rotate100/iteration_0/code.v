module TopModule (
    input clk,               // Input clock signal
    input load,              // Synchronous load signal
    input [1:0] ena,         // Enable signals for rotation
    input [99:0] data,       // 100-bit input data
    output reg [99:0] q      // 100-bit output representing the rotator state
);

// Register to hold the current state of the rotator
reg [99:0] shift_reg;

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 3.1: Load Operation
    if (load) begin
        shift_reg <= data;  // Load the shift register with the input data
    end
    else begin
        // Step 3.2: Rotation Logic
        case (ena)
            2'b01: begin
                // Rotate Right: LSB moves to MSB position
                shift_reg <= {shift_reg[0], shift_reg[99:1]};
            end
            2'b10: begin
                // Rotate Left: MSB moves to LSB position
                shift_reg <= {shift_reg[98:0], shift_reg[99]};
            end
            default: begin
                // No Operation: Maintain current state
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Step 4: Output Assignment
assign q = shift_reg;  // Assign the value of shift_reg to the output q

endmodule