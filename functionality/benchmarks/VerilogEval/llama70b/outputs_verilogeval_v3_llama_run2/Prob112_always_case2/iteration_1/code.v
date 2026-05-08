// Step 1: Define the module interface
module TopModule(
    // input port in as a 4-bit vector
    input [3:0] in,
    // output port pos as a 2-bit vector
    // Fix 1: Declare pos as a reg instead of a wire
    output reg [1:0] pos
);

// Step 2: Determine the priority encoding logic
// The priority encoder should output the position of the first 1 bit in the input vector
// If none of the input bits are high, the output should be 0

// Step 3: Implement the priority encoding logic
// We can use a combination of logical operations to achieve this
always @(*) begin
    // Step 4: Handle the case where none of the input bits are high
    // If the input is 4'b0000, output 2'b00
    if (in == 4'b0000) begin
        // Step 5: Assign the output value to 2'b00
        pos = 2'b00;
    end
    // If the first bit is high, output 2'b00
    else if (in[0] == 1'b1) begin
        // Step 5: Assign the output value to 2'b00
        pos = 2'b00;
    end
    // If the second bit is high and the first bit is low, output 2'b01
    // Fix 2: Add condition to check if the first bit is low
    else if (in[1] == 1'b1 && in[0] == 1'b0) begin
        // Step 5: Assign the output value to 2'b01
        pos = 2'b01;
    end
    // If the third bit is high and the first two bits are low, output 2'b10
    // Fix 3: Add conditions to check if the first two bits are low
    else if (in[2] == 1'b1 && in[1] == 1'b0 && in[0] == 1'b0) begin
        // Step 5: Assign the output value to 2'b10
        pos = 2'b10;
    end
    // If the fourth bit is high and the first three bits are low, output 2'b11
    // Fix 4: Add conditions to check if the first three bits are low
    else if (in[3] == 1'b1 && in[2] == 1'b0 && in[1] == 1'b0 && in[0] == 1'b0) begin
        // Step 5: Assign the output value to 2'b11
        pos = 2'b11;
    end
end

endmodule