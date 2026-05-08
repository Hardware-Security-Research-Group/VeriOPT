module TopModule (
    input clk,         // Clock signal
    input resetn,      // Active-low synchronous reset signal
    input in,          // Input signal to the shift register
    output out         // Output signal from the shift register
);

// Step 2: Register Declaration
reg [3:0] shift_reg;  // 4-bit register to hold the values of the shift register

// Step 3: Always Block for Synchronous Logic
always @(posedge clk) begin
    // Step 3a: Reset Logic
    if (!resetn) begin
        shift_reg <= 4'b0000;  // Reset shift register to initial state
    end else begin
        // Step 3b: Shift Logic
        shift_reg <= {shift_reg[2:0], in};  // Shift left and input 'in' to LSB
    end
end

// Step 4: Output Logic
assign out = shift_reg[3];  // Assign the MSB of shift_reg to the output 'out'

endmodule