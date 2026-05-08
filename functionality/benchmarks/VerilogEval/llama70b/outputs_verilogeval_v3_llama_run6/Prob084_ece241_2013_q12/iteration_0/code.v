// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input clk, 
    input enable, 
    input S, 
    input A, 
    input B, 
    input C, 
    output reg Z
);

// Step 2: Create an 8-bit shift register with 8 D-type flip-flops
reg [7:0] Q; // output labels Q[0] to Q[7]

// Step 3: Define the behavior of the shift register
always @(posedge clk) begin
    // When the enable input is high, shift the bits in the shift register
    if (enable) begin
        Q[7:1] <= Q[6:0]; // shift the bits
        Q[0] <= S; // MSB (Most Significant Bit) should be shifted in first
    end
end

// Step 4: Extend the circuit to have 3 additional inputs A, B, C and an output Z
// No code needed for this step, just a note that we will use A, B, C to select the output of the shift register

// Step 5: Implement the multiplexers to select the output of the shift register
always @(*) begin
    // Use a multiplexer to select the output of the shift register based on the inputs A, B, C
    case ({A, B, C}) // 3-bit input to select the output of the shift register
        3'b000: Z <= Q[0]; // When ABC is 000, Z should be equal to Q[0]
        3'b001: Z <= Q[1]; // When ABC is 001, Z should be equal to Q[1]
        3'b010: Z <= Q[2]; // When ABC is 010, Z should be equal to Q[2]
        3'b011: Z <= Q[3]; // When ABC is 011, Z should be equal to Q[3]
        3'b100: Z <= Q[4]; // When ABC is 100, Z should be equal to Q[4]
        3'b101: Z <= Q[5]; // When ABC is 101, Z should be equal to Q[5]
        3'b110: Z <= Q[6]; // When ABC is 110, Z should be equal to Q[6]
        3'b111: Z <= Q[7]; // When ABC is 111, Z should be equal to Q[7]
        default: Z <= 1'b0; // default output
    endcase
end

// Step 6: Combine the shift register and multiplexers to form the TopModule
// No additional code needed for this step, the module is complete

endmodule