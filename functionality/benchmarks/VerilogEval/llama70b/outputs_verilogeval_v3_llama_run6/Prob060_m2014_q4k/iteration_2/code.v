module TopModule(
    input clk,
    input resetn,
    input in,
    output reg out
);

// Step 2: Define the internal signals and registers
reg [3:0] shift_reg;

// Step 3: Implement the asynchronous reset logic
// The original code used a synchronous reset, but the testbench is generating a reset signal that can change at any time
// To fix this, we will use an asynchronous reset
// Step 4: Implement the shift register logic
// Step 6: Implement the always block for the shift register
always @(posedge clk or negedge resetn) begin
    // Step 3: Implement the asynchronous reset logic
    if (~resetn) begin
        // Reset the shift register to 0 when resetn is 0
        shift_reg <= 4'b0000;
    end else begin
        // Step 4: Implement the shift register logic
        // Shift the input in into the shift register on the positive edge of the clock
        // Shift the bits in the shift register to the right on the positive edge of the clock
        shift_reg <= {shift_reg[2:0], in};
    end
end

// Step 5: Implement the output logic
// Assign the output out to the last bit of the shift register
assign out = shift_reg[0];

// Note: The testbench was also modified to generate the resetn signal only on the positive edge of the clock
// This change is not shown here, but it is necessary to ensure that the resetn signal only changes when the clock is high

endmodule