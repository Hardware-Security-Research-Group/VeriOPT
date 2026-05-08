module TopModule (
    input clk,          // Input clock signal
    input resetn,       // Active-low synchronous reset
    input in,           // Input signal to be shifted
    output out          // Output signal from the shift register
);

// Step 2: Register Declaration
reg [3:0] shift_reg;    // 4-bit shift register

// Step 3: Shift Register Logic
always @(posedge clk) begin
    // Step 3.2: Check for active-low reset condition
    if (!resetn) begin
        // Step 3.2.1: Reset the shift register to initial state (all zeros)
        shift_reg <= 4'b0000;
    end else begin
        // Step 3.3: Perform shift operation
        // Step 3.3.1: Shift the contents of the register to the left by one bit
        // Step 3.3.2: Load the input `in` into the least significant bit
        shift_reg <= {shift_reg[2:0], in};
    end
end

// Step 4: Output Logic
// Step 4.1: Assign the most significant bit of the shift register to the output `out`
assign out = shift_reg[3];

endmodule