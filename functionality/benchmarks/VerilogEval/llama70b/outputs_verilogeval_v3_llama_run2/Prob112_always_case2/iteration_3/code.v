module TopModule(
    input [3:0] in,
    output reg [1:0] pos // Fix: Changed output type to reg
);

// Step 1: Define the Module and Ports
// Module TopModule is defined with input port in (4 bits) and output port pos (2 bits)

// Step 2: Determine the Priority Encoder Logic
// The priority encoder should output the position of the first 1 bit in the input vector

// Step 3: Implement the Combinational Logic
// Use a loop to iterate through the bits of the input from most significant to least significant and return the position of the first 1 bit
always @(in) begin
    // Fix: Initialize pos to 0
    pos = 2'b00;
    // Loop through the bits of the input from most significant to least significant
    for (int i = 3; i >= 0; i--) begin
        // Check if the current bit is 1
        if (in[i] == 1'b1) begin
            // Fix: Use a case statement to determine the position of the first 1 bit
            case(i)
                3: pos = 2'b11; // Output 3
                2: pos = 2'b10; // Output 2
                1: pos = 2'b01; // Output 1
                0: pos = 2'b00; // Output 0
            endcase
            // Fix: Break out of the loop once the first 1 bit is found
            break;
        end
    end
    // Fix: Handle the case where the input vector is all zeros
    if (pos == 2'b00 && in == 4'b0) begin
        pos = 2'b00; // Output 0 if input vector is all zeros
    end
end

// Step 5: Assign the Output
// The output pos is assigned based on the priority encoder logic
// No additional code is needed here as the output is already assigned in the always block

endmodule