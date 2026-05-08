`timescale 1ns / 1ps

// Module Declaration for the right shifter
module right_shifter (
    input clk,          // Clock signal
    input d,            // Input signal to be right-shifted
    output reg [7:0] q  // Output signal representing the result of the right shift operation
);

// Step 2: Initialize the register to 0
initial begin
    // Initialize the register q to 8'b00000000
    q = 8'b00000000;
end

// Step 3: Define the always block triggered by the rising edge of clk
always @(posedge clk) begin
    // Step 4: Perform the right shift operation
    // Right shift the register q by 1
    q <= (q >> 1);

    // Update the most significant bit with the input signal d
    q[7] <= d;
end

endmodule