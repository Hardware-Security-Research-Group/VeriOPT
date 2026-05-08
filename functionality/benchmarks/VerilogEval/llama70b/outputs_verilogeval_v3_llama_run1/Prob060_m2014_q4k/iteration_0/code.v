module TopModule(
    input clk,
    input resetn,
    input in,
    output out
);
// Step 1: Define the module and its ports
// The module is defined as TopModule with input ports clk, resetn, in, and output port out

// Step 2: Determine the internal signals and registers
reg [3:0] shift_reg; // Define a 4-bit register to store the shift register values

// Step 3: Implement the reset logic
always @(posedge clk) begin
    // Reset the shift register when resetn is low
    if (!resetn) begin
        // Reset the shift register to all zeros
        shift_reg <= 4'b0000; // Implement the reset logic
    end else begin
        // Step 4: Implement the shift register logic
        // Shift the input signal 'in' into the register on each positive edge of the clock
        shift_reg <= {in, shift_reg[3:1]}; // Implement the shift register logic
    end
end

// Step 5: Assign the output
// The output 'out' should be the last bit of the shift register
assign out = shift_reg[0]; // Assign the output

endmodule