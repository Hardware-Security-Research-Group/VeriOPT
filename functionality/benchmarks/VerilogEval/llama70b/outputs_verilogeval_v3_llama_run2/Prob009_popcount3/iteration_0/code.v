// Step 1: Define the Module Interface
module TopModule(
    input [2:0] in,  // 3-bit input vector
    output [1:0] out  // 2-bit output vector
);

// Step 2: Determine the Population Count Logic
// The population count circuit needs to count the number of '1's in the 3-bit input vector.
// To count the number of '1's, we can use the following logic:
// - If all 3 bits are '1', the output is 11 (3 in binary).
// - If 2 bits are '1', the output is 10 (2 in binary).
// - If 1 bit is '1', the output is 01 (1 in binary).
// - If no bits are '1', the output is 00 (0 in binary).

// Step 3: Implement the Combinational Logic
// We can implement the combinational logic using the AND, OR, and NOT operators.
wire one_bit_count;  // Count the number of '1's in the input vector
wire two_bit_count;  // Count the number of pairs of '1's in the input vector
assign one_bit_count = in[0] | in[1] | in[2];  // Count the number of '1's
assign two_bit_count = (in[0] & in[1]) | (in[1] & in[2]) | (in[2] & in[0]);  // Count the number of pairs of '1's

// Step 4: Write the Verilog Code for the Combinational Logic
// We can write the Verilog code for the combinational logic using the following steps:
// - Declare the input and output ports.
// - Define the combinational logic using the AND, OR, and NOT operators.
// - Assign the output values based on the input values.
reg [1:0] count;  // Output of the population count logic
always @(*) begin
    // Assign the output value based on the count
    if (in[0] && in[1] && in[2]) begin
        count = 2'b11;  // If all 3 bits are '1', the output is 11 (3 in binary)
    end else if ((in[0] && in[1]) || (in[1] && in[2]) || (in[2] && in[0])) begin
        count = 2'b10;  // If 2 bits are '1', the output is 10 (2 in binary)
    end else if (in[0] || in[1] || in[2]) begin
        count = 2'b01;  // If 1 bit is '1', the output is 01 (1 in binary)
    end else begin
        count = 2'b00;  // If no bits are '1', the output is 00 (0 in binary)
    end
end

// Step 5: Assign the output value
assign out = count;  // Assign the output value based on the count

endmodule