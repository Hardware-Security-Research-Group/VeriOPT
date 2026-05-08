module TopModule(
    input clk,             // Clock signal
    input load,            // Load signal (synchronous active high)
    input [1:0] ena,       // Enable signal for rotation
    input [99:0] data,     // 100-bit input data
    output reg [99:0] q    // 100-bit output data
);

// Step 2: Declare Internal Registers
reg [99:0] shift_reg;     // 100-bit register to hold data

// Step 3: Implement Synchronous Logic
always @(posedge clk) begin
    // Step 4: Handle Synchronous Load
    if (load) begin
        // Step 4a: Load the shift register with input data
        shift_reg <= data;
    end else begin
        // Step 5: Handle Rotation Logic
        case (ena)
            // Step 5b(i): Rotate right by one bit
            2'b01: begin
                shift_reg <= {shift_reg[0], shift_reg[99:1]};
            end
            // Step 5b(ii): Rotate left by one bit
            2'b10: begin
                shift_reg <= {shift_reg[98:0], shift_reg[99]};
            end
            // Step 5b(iii): Do not rotate
            default: begin
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Step 6: Assign Output
assign q = shift_reg; // Step 6a: Assign the value of shift_reg to output q

endmodule