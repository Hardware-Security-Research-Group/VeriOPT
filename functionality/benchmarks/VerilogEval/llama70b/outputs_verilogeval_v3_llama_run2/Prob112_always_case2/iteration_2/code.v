module TopModule(
    input [3:0] in,
    output reg [1:0] pos // Fix: Changed output type to reg
);

// Step 1: Define the Module and Ports
// Module TopModule is defined with input port in (4 bits) and output port pos (2 bits)

// Step 2: Determine the Priority Encoder Logic
// The priority encoder should output the position of the first 1 bit in the input vector

// Step 3: Implement the Combinational Logic
// Use a case statement or if-else statements to check each bit of the input vector from MSB to LSB
always @(in) begin
    // Fix: Added condition to handle the case where the input vector is all zeros
    if (in == 4'b0) begin
        pos = 2'b00; // Output 0 if input vector is all zeros
    end
    // Step 3.1: Check if the MSB (bit 3) is 1, if so, output 3
    else if (in[3] == 1'b1) begin
        pos = 2'b11; // Output 3 as a 2-bit binary number
    end
    // Step 3.2: If MSB is 0, check if the next bit (bit 2) is 1, if so, output 2
    else if (in[2] == 1'b1) begin
        pos = 2'b10; // Output 2 as a 2-bit binary number
    end
    // Step 3.3: If bits 3 and 2 are 0, check if the next bit (bit 1) is 1, if so, output 1
    else if (in[1] == 1'b1) begin
        pos = 2'b01; // Output 1 as a 2-bit binary number
    end
    // Step 3.4: If bits 3, 2, and 1 are 0, check if the LSB (bit 0) is 1, if so, output 0
    else if (in[0] == 1'b1) begin
        pos = 2'b00; // Output 0 as a 2-bit binary number
    end
end

// Step 5: Assign the Output
// The output pos is assigned based on the priority encoder logic
// No additional code is needed here as the output is already assigned in the always block

// Fix: The output type was already changed to reg in the previous fix
// This code should now correctly handle the case where the input vector is all zeros

endmodule