module TopModule(
    input [3:0] in,  // 4-bit input vector
    output reg [1:0] pos  // 2-bit output vector, changed from wire to reg to allow assignment
);

// Step 1: Declare the input and output ports
// Step 2: Determine the possible combinations of the 4-bit input vector
// Since it's a 4-bit number, there are 2^4 = 16 possible combinations

// Step 3: Determine the priority encoder logic
// If the most significant bit (MSB) of the input vector is 1, output 3
// If the MSB is 0 and the second bit is 1, output 2
// If the MSB and second bit are 0 and the third bit is 1, output 1
// If the MSB, second bit, and third bit are 0 and the least significant bit (LSB) is 1, output 0
// If none of the input bits are high (i.e., input is zero), output 0
always @(*) begin
    // Step 4: Implement the priority encoder logic using Verilog code
    // Changed the implementation to use if-else statements instead of case statement
    // to correctly implement the priority encoder logic
    if (in[3]) begin  // Check MSB
        // Step 5: Assign the output value to the pos port
        pos = 2'b11;  // Output 3
    end else if (in[2]) begin  // Check second bit
        pos = 2'b10;  // Output 2
    end else if (in[1]) begin  // Check third bit
        pos = 2'b01;  // Output 1
    end else if (in[0]) begin  // Check LSB
        pos = 2'b00;  // Output 0
    end else begin
        pos = 2'b00;  // Output 0 if none of the input bits are high
    end
end

endmodule