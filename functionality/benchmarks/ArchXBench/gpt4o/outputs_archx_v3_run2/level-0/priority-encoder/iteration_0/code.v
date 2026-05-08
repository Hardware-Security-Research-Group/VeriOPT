module priority_encoder_4to2 (
    input  [3:0] in,   // Step 1: Declare input port 'in' as a 4-bit vector
    output [1:0] out,  // Step 1: Declare output port 'out' as a 2-bit vector
    output       valid // Step 1: Declare output port 'valid' as a 1-bit signal
);

    // Step 2: Implement combinational logic for 'valid'
    // 'valid' is high if any bit in 'in' is '1'
    assign valid = |in; // Reduction OR operation to check if any input is active

    // Step 2: Implement combinational logic for 'out'
    // Determine the highest-priority active input and assign its index to 'out'
    assign out = (in[3] ? 2'b11 : // If 'in[3]' is '1', highest priority, assign '11'
                 (in[2] ? 2'b10 : // Else if 'in[2]' is '1', assign '10'
                 (in[1] ? 2'b01 : // Else if 'in[1]' is '1', assign '01'
                 (in[0] ? 2'b00 : // Else if 'in[0]' is '1', assign '00'
                 2'b00))));       // Default case (though not needed if valid is implemented correctly)

    // Note: The logic ensures that the highest priority bit is selected and converted to binary index

endmodule