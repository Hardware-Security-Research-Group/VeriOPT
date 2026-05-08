module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Implementation Step 1: Input Validation
// Check if any input is high (active)
// If no input is high or more than one input is high, output should be 0
reg [2:0] temp_out;
always @(*) begin
    // Implementation Step 2: Encoder Logic
    // Use combinational logic to encode the index of the highest active input into a 3-bit binary representation
    // If an input is 'X' or 'Z', the corresponding output bits should also be 'X'
    temp_out = 3'b000; // default output
    if (in[7]) temp_out = 3'b111; // in[7] has the highest priority
    else if (in[6]) temp_out = 3'b110;
    else if (in[5]) temp_out = 3'b101;
    else if (in[4]) temp_out = 3'b100;
    else if (in[3]) temp_out = 3'b011;
    else if (in[2]) temp_out = 3'b010;
    else if (in[1]) temp_out = 3'b001;
    else if (in[0]) temp_out = 3'b000;
    
    // Implementation Step 3: Handling Invalid Inputs
    // When the input vector has no bits set or more than one bit set, the encoder must drive its outputs to 0
    // Any X or Z on any input bit must propagate through so that the corresponding output bits become X
    if ($isunknown(in) || ($countones(in) != 1)) 
    // FIX: Check for $isunknown(in) to handle the case where an input is 'X' or 'Z'
    temp_out = 3'bx; // propagate unknown values
    
    // Implementation Step 4: Output Generation
    // Use the validated inputs to generate the 3-bit binary output representing the index of the highest active input
    out = temp_out;
    
    // FIX: Handle the case where no input is high
    if ($countones(in) == 0) out = 3'b000;
end

// Implementation Step 5: Combinational Logic Implementation
// Implement the encoder logic using purely combinational logic, without any sequential elements
// already implemented in the always block above

endmodule