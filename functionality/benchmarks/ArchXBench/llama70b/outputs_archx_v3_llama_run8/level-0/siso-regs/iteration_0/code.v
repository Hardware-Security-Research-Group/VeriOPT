module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 1: Declare the module
// Step 1.1: Declare the input ports (clk, rst, sin)
// Step 1.2: Declare the output port (sout)

// Step 2: Define the shift register
// Step 2.1: Define the WIDTH parameter
parameter WIDTH = 8;
// Step 2.2: Define the shift_reg register array
reg [WIDTH-1:0] shift_reg;

// Step 3: Implement the shift logic
// Step 3.1: Describe the shift logic using a always block
always @(posedge clk) begin
    // Step 3.2: Shift the data from the serial input (sin) to the LSB of the shift register
    // Step 3.3: Shift the data from the shift register to the serial output (sout)
    if (~rst) begin
        shift_reg <= {WIDTH{1'b0}};
    end else begin
        shift_reg <= {shift_reg[WIDTH-2:0], sin};
    end
end

// Step 4: Implement synchronous reset
// Step 4.1: Describe the reset logic using a always block
// Step 4.2: Clear the shift register when the reset signal (rst) is high
// Already implemented in the always block above

// Step 5: Assign the serial output
// Step 5.1: Assign the serial output (sout) to the MSB of the shift register
assign sout = shift_reg[WIDTH-1];

endmodule