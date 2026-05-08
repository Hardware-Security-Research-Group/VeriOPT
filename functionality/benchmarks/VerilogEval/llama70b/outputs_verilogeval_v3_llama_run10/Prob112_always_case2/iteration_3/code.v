module TopModule(
    input [3:0] in,
    output reg [1:0] pos
);

// Step 1: Define the Module Interface
// Module name is TopModule, input port 'in' is a 4-bit vector, and output port 'pos' is a 2-bit vector

// Step 2: Determine the Priority Encoder Logic
// Identify the possible input combinations (16) for a 4-bit input vector
// Determine the output for each input combination based on the priority encoder rules

// Step 3: Implement the Priority Encoder Logic using Verilog
always @(*) begin
    // Fix: Correctly implement the priority encoder logic
    // If the most significant bit (MSB) is 1, output 11 (3 in decimal)
    if (in[3] == 1'b1) begin
        pos = 2'b11; // Fix: Output 11 for MSB
    end
    // If the MSB is 0 and the second bit is 1, output 10 (2 in decimal)
    else if (in[2] == 1'b1) begin
        pos = 2'b10; // Fix: Output 10 for second bit
    end
    // If the MSB and second bit are 0 and the third bit is 1, output 01 (1 in decimal)
    else if (in[1] == 1'b1) begin
        pos = 2'b01; // Fix: Output 01 for third bit
    end
    // If the MSB, second bit, and third bit are 0 and the least significant bit (LSB) is 1, output 00 (0 in decimal)
    else if (in[0] == 1'b1) begin
        pos = 2'b00; // Fix: Output 00 for LSB
    end
    // Fix: Handle the case where all input bits are 0
    else begin
        pos = 2'b00; // Fix: Output 00 for all zeros
    end
end

// Step 4: Combine the Code into a Single Module
// The code is already combined into a single module named TopModule

endmodule