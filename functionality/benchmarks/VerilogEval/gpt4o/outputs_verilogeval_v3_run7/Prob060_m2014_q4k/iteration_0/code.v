module TopModule (
    input clk,
    input resetn,
    input in,
    output out
);

// Step 2: Declare a 4-bit register to hold the shift values.
reg [3:0] shift_register;

// Step 3: Implement Synchronous Logic
always @(posedge clk) begin
    // Step 3a: Implement synchronous reset logic
    if (!resetn) begin
        // Reset all bits in the shift register to zero
        shift_register <= 4'b0000;
    end else begin
        // Step 4: Implement Shift Logic
        // Shift the values in the register to the left
        shift_register <= {shift_register[2:0], in};
    end
end

// Step 5: Connect Output
// Assign the value of the most significant bit of the shift register to the output
assign out = shift_register[3];

endmodule