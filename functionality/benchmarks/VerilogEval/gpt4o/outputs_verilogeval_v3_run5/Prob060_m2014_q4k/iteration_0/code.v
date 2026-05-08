module TopModule (
    input clk,        // Clock input
    input resetn,     // Active-low synchronous reset
    input in,         // Input to the shift register
    output out        // Output from the shift register
);

// Step 2: Declare the Shift Register
reg [3:0] shift_reg; // 4-bit register to hold the state of the shift register

// Step 3: Implement the Shift Register Logic
always @(posedge clk) begin
    // Substep 3a: Check for active-low reset
    if (!resetn) begin
        shift_reg <= 4'b0000; // Reset the shift register to 0
    end else begin
        // Substep 3b: Shift operation
        shift_reg <= {shift_reg[2:0], in}; // Shift left and insert 'in' at LSB
    end
end

// Step 4: Assign the Output
assign out = shift_reg[3]; // Output the MSB of the shift register

endmodule