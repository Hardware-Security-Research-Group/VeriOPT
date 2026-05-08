module TopModule(
    input [3:0] in,
    output reg [1:0] pos // Fix: Changed 'pos' from wire to reg to match testbench declaration
);

// Step 1: Define the Module Interface
// Module name is TopModule, input port 'in' is a 4-bit vector, and output port 'pos' is a 2-bit vector

// Step 2: Determine the Priority Encoder Logic
// Identify the possible input combinations (16) for a 4-bit input vector
// Determine the output for each input combination based on the priority encoder rules

// Step 3: Implement the Priority Encoder Logic using Verilog
always @(*) begin
    // If the most significant bit (MSB) is 1, output 11 (3 in decimal)
    if (in[3] == 1'b1) begin
        pos = 2'b11; // Step 3: Implement the MSB condition
    end
    // If the MSB is 0 and the second bit is 1, output 10 (2 in decimal)
    else if (in[2] == 1'b1) begin
        pos = 2'b10; // Step 3: Implement the second bit condition
    end
    // If the MSB and second bit are 0 and the third bit is 1, output 01 (1 in decimal)
    else if (in[1] == 1'b1) begin
        pos = 2'b01; // Step 3: Implement the third bit condition
    end
    // If the MSB, second bit, and third bit are 0 and the least significant bit (LSB) is 1, output 00 (0 in decimal)
    else if (in[0] == 1'b1) begin
        pos = 2'b00; // Step 3: Implement the LSB condition
    end
    // Step 4: Handle the Case where all Input Bits are 0
    // If all input bits are 0, output 00 (0 in decimal)
    else begin
        pos = 2'b00; // Step 4: Handle the case where all input bits are 0
    end
end

// Step 5: Combine the Code into a Single Module
// The code is already combined into a single module named TopModule

endmodule