module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Implementation Step 2: Register Declaration
reg [7:0] shift_reg; // 8-bit register to store the parallel input data

// Implementation Step 6: Reset Logic
always @(posedge clk or posedge rst) begin
    // Implementation Step 7: Clock Edge Detection and Reset Logic
    if (rst) begin
        // Reset the shift register to its default value (0)
        shift_reg <= 8'd0;
    end else begin
        // Implementation Step 3: Load Logic
        if (load) begin
            // Load the parallel input data into the shift register
            shift_reg <= pin;
        end else begin
            // Implementation Step 4: Shift Logic
            // Shift the data in the shift register one bit to the right
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end
end

// Implementation Step 5: Serial Output
assign sout = shift_reg[0]; // Assign the least significant bit (LSB) of the shift register to the sout output

endmodule