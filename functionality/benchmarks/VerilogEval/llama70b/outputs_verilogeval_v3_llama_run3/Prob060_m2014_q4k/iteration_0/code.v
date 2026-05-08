module TopModule(
    input  clk,
    input  resetn,
    input  in,
    output out
);

// Step 1: Define the Module Interface
// (Already defined in the module declaration above)

// Step 2: Declare Registers for the Shift Register
reg [3:0] shift_reg; // Declare a 4-bit register to implement the shift register

// Step 3: Implement the Shift Register Logic
always @(posedge clk) begin
    // On the positive edge of the clock, shift the input signal into the most significant bit of the shift register
    if (!resetn) begin // Check for reset condition
        // Step 4: Implement Synchronous Reset
        shift_reg <= 4'd0; // Reset the shift register to all zeros
    end else begin
        shift_reg <= {in, shift_reg[3:1]}; // Shift the input signal into the most significant bit and shift the remaining bits one position to the right
    end
end

// Step 5: Assign the Output Signal
assign out = shift_reg[0]; // Assign the least significant bit of the shift register to the output signal

endmodule