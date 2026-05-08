`timescale 1ns/1ns

// Module Declaration
module gray_counter8(
    input wire clk,        // Clock signal
    input wire rst,        // Synchronous active-high reset
    output wire [7:0] count // Output: Gray code sequence
);

// Step 2: Internal Binary Counter

// Step 2a: Declare an 8-bit register to store the current binary count
reg [7:0] binary_count;

// Step 3: Binary to Gray Code Conversion

// Step 3a: Use a continuous assignment to convert binary count to Gray code
wire [7:0] gray_count = binary_count ^ (binary_count >> 1);

// Step 2b and 2c: Increment binary count on posedge clk, reset if rst is high
always @(posedge clk) begin
    if (rst) begin
        // Step 5a: Reset binary_count to 0 when rst is high
        binary_count <= 8'b0;
    end else begin
        // Increment the binary counter
        binary_count <= binary_count + 1;
    end
end

// Step 4: Output Assignment

// Step 4a: Assign the gray_count to the output port count
assign count = gray_count;

endmodule