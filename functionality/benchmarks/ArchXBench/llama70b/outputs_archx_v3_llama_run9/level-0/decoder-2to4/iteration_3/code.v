// Define the NOT gate module
module not (
    output reg out, // Output of the NOT gate
    input in // Input to the NOT gate
);
    // Implementation of the NOT gate
    // Fix: Added always @(*) block to update output whenever input changes
    always @(*) begin
        // Fix: Used bitwise NOT operator to invert the input
        out = ~in; 
    end
endmodule

// Define the AND gate module
module and (
    output reg out, // Output of the AND gate
    input a, // First input to the AND gate
    input b, // Second input to the AND gate
    input c // Third input to the AND gate
);
    // Implementation of the AND gate
    // Fix: Added always @(*) block to update output whenever input changes
    always @(*) begin
        // Fix: Used bitwise AND operator to perform the AND operation
        out = a & b & c; 
    end
endmodule

// Define the 2-to-4 decoder module
module decoder_2to4 (
    input  [1:0] in, // 2-bit input to the decoder
    input        enable, // Enable signal for the decoder
    output reg [3:0] out // 4-bit output of the decoder
);
    // Create wires to hold the inverted inputs
    wire not_in1, not_in0; // Wires to hold the inverted inputs
    // Instantiate the NOT gates to invert the inputs
    // Fix: Changed port mapping to correct order
    not u_not_in1 (not_in1, in[1]); // Fix: Inverted in[1]
    // Fix: Changed port mapping to correct order
    not u_not_in0 (not_in0, in[0]); // Fix: Inverted in[0]

    // Instantiate the AND gates to perform the decoding
    wire and_out0, and_out1, and_out2, and_out3;
    // Fix: Changed port mapping to correct order
    and u_and_out0 (and_out0, not_in1, not_in0, enable); // Fix: Implemented AND operation for out[0]
    // Fix: Changed port mapping to correct order
    and u_and_out1 (and_out1, not_in1, in[0], enable); // Fix: Implemented AND operation for out[1]
    // Fix: Changed port mapping to correct order
    and u_and_out2 (and_out2, in[1], not_in0, enable); // Fix: Implemented AND operation for out[2]
    // Fix: Changed port mapping to correct order
    and u_and_out3 (and_out3, in[1], in[0], enable); // Fix: Implemented AND operation for out[3]

    // Fix: Added check for enable signal
    always @(*) begin
        if (enable) begin
            // Fix: Assigned AND gate outputs to out when enable is high
            out[0] = and_out0;
            out[1] = and_out1;
            out[2] = and_out2;
            out[3] = and_out3;
        end else begin
            // Fix: Set out to 0 when enable is low
            out = 4'b0000;
        end
    end
endmodule