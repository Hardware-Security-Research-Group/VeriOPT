module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 2: Input Validation
// Check if there is one and only one bit set in the input, else drive output to zero
wire valid_input = (in[0] + in[1] + in[2] + in[3] + in[4] + in[5] + in[6] + in[7] == 1);

// Step 3 and Step 5: Combinational Logic for Encoding and Output Assignment
// Use a continuous assignment to determine the binary index of the high bit
assign out = (valid_input ? (
                in[0] ? 3'b000 :
                in[1] ? 3'b001 :
                in[2] ? 3'b010 :
                in[3] ? 3'b011 :
                in[4] ? 3'b100 :
                in[5] ? 3'b101 :
                in[6] ? 3'b110 :
                in[7] ? 3'b111 :
                3'b000 // Default case, should not reach here due to valid_input check
            ) : 3'b000);

// Step 4: Handling Invalid Inputs
// Propagate any X or Z states from input to the output
assign out = |in === 1'bx ? 3'bxxx : 
             |in === 1'bz ? 3'bzzz :
             out;

endmodule