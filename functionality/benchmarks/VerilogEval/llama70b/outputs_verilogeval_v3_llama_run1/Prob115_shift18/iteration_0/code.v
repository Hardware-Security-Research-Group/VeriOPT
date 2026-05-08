module TopModule(
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Implementation Step 1: Initialize the Shift Register
reg [63:0] shift_register; // Initialize a 64-bit register

// Implementation Step 2: Load the Shift Register
always @(posedge clk) begin
    // Implementation Step 2: Load the Shift Register
    if (load) begin // Check if the load signal is active high
        // Load the data input into the shift register
        shift_register <= data;
    end else if (ena) begin // Implementation Step 3: Enable Shifting
        // Implementation Step 4: Determine Shift Amount and Direction
        case (amount)
            2'b00: begin // Shift left by 1 bit
                // Implementation Step 5: Shift the Register
                shift_register <= {shift_register[62:0], 0}; // Shift left by 1 bit
            end
            2'b01: begin // Shift left by 8 bits
                // Implementation Step 5: Shift the Register
                shift_register <= {shift_register[55:0], {8{1'b0}}}; // Shift left by 8 bits
            end
            2'b10: begin // Shift right by 1 bit
                // Implementation Step 5: Shift the Register
                shift_register <= {shift_register[63], shift_register[63:1]}; // Arithmetic right shift by 1 bit
            end
            2'b11: begin // Shift right by 8 bits
                // Implementation Step 5: Shift the Register
                shift_register <= {{8{shift_register[63]}}, shift_register[63:8]}; // Arithmetic right shift by 8 bits
            end
        endcase
    end
end

// Implementation Step 6: Assign the Shifted Value
always @(posedge clk) begin
    q <= shift_register; // Assign the shifted value to the output q
end

endmodule