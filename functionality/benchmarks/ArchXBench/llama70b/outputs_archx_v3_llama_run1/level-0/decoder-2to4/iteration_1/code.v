// NOT gate module
module not (
    output wire out, // Fix: Added wire keyword to output port
    input wire in // Fix: Added wire keyword to input port
);
    // Implement NOT gate logic
    assign out = ~in; // Fix: Corrected NOT gate logic implementation
endmodule

// AND gate module
module and (
    output wire out, // Fix: Added wire keyword to output port
    input wire a, // Fix: Added wire keyword to input port
    input wire b, // Fix: Added wire keyword to input port
    input wire c // Fix: Added wire keyword to input port
);
    // Implement AND gate logic
    assign out = a & b & c; // Fix: Corrected AND gate logic implementation
endmodule

// Step 1: Define the Module and Parameters
module decoder_2to4 (
    input wire [1:0] in, // Fix: Added wire keyword to input port
    input wire enable, // Fix: Added wire keyword to input port
    output wire [3:0] out // Fix: Added wire keyword to output port
);

    // Step 2: Implement the Logic for Each Output Bit
    // For out[0]: out[0] = ~in[1] & ~in[0] & enable
    // For out[1]: out[1] = ~in[1] &  in[0] & enable
    // For out[2]: out[2] =  in[1] & ~in[0] & enable
    // For out[3]: out[3] =  in[1] &  in[0] & enable

    // Step 3: Implement the NOT Gate Instances
    // Fix: Declared wires for NOT gate outputs
    wire not_in1; // Fix: Declared wire for NOT gate output
    wire not_in0; // Fix: Declared wire for NOT gate output
    not i_not_in1 (not_in1, in[1]); // NOT gate instance for in[1]
    not i_not_in0 (not_in0, in[0]); // NOT gate instance for in[0]

    // Step 4: Implement the AND Gate Instances
    // Fix: Declared wires for AND gate outputs
    wire out0_temp; // Fix: Declared wire for AND gate output
    wire out1_temp; // Fix: Declared wire for AND gate output
    wire out2_temp; // Fix: Declared wire for AND gate output
    wire out3_temp; // Fix: Declared wire for AND gate output
    and i_and_out0 (out0_temp, not_in1, not_in0, enable); // AND gate instance for out[0]
    and i_and_out1 (out1_temp, not_in1, in[0], enable); // AND gate instance for out[1]
    and i_and_out2 (out2_temp, in[1], not_in0, enable); // AND gate instance for out[2]
    and i_and_out3 (out3_temp, in[1], in[0], enable); // AND gate instance for out[3]

    // Step 5: Add Enable Logic to the output
    // Fix: Added AND gate instances to implement enable logic
    and i_and_out0_final (out[0], out0_temp, enable); // Add enable logic to out[0]
    and i_and_out1_final (out[1], out1_temp, enable); // Add enable logic to out[1]
    and i_and_out2_final (out[2], out2_temp, enable); // Add enable logic to out[2]
    and i_and_out3_final (out[3], out3_temp, enable); // Add enable logic to out[3]

endmodule