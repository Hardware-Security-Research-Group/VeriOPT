// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

// Step 2: Implement the 8-bit shift register
// Create an 8-bit shift register with 8 D-type flip-flops, labeled Q[0] to Q[7]
reg [7:0] Q;
always @(posedge clk) begin
    // The enable input 'enable' is synchronous active high and controls whether to shift
    if (enable) begin
        // Shift the bits in the shift register
        Q[7:1] <= Q[6:0];
        // The shift register input should be called 'S', which feeds the input of Q[0] (MSB is shifted in first)
        Q[0] <= S;
    end
end

// Step 3: Implement the multiplexers
// Create a multiplexer to select one of the 8 flip-flop outputs Q[0] to Q[7] based on the inputs A, B, and C
// The multiplexer should output the selected flip-flop output to Z
always @(*) begin
    // Step 4: Define the multiplexer selection logic
    // When ABC is 000, Z should be equal to Q[0]
    // When ABC is 001, Z should be equal to Q[1]
    // This pattern should continue for all 8 possible combinations of A, B, and C
    case ({A, B, C})
        3'b000: Z = Q[0]; // Step 4: Select Q[0] when ABC is 000
        3'b001: Z = Q[1]; // Step 4: Select Q[1] when ABC is 001
        3'b010: Z = Q[2]; // Step 4: Select Q[2] when ABC is 010
        3'b011: Z = Q[3]; // Step 4: Select Q[3] when ABC is 011
        3'b100: Z = Q[4]; // Step 4: Select Q[4] when ABC is 100
        3'b101: Z = Q[5]; // Step 4: Select Q[5] when ABC is 101
        3'b110: Z = Q[6]; // Step 4: Select Q[6] when ABC is 110
        3'b111: Z = Q[7]; // Step 4: Select Q[7] when ABC is 111
    endcase
end

// Step 5: Implement the sequential logic
// Ensure all sequential logic is triggered on the positive edge of the clock 'clk'
// Use the 'enable' input to control the shifting of the shift register
// (already done in the always block for the shift register)

endmodule