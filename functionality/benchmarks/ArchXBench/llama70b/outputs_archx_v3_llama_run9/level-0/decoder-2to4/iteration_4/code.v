// Define the NOT gate module
module not (
    output logic out, // Output of the NOT gate
    input logic in // Input to the NOT gate
);
    // Fix: Replaced always @(*) with always_comb for combinational logic
    always_comb out = ~in; // Fix: Used bitwise NOT operator to invert the input
endmodule

// Define the AND gate module
module and (
    output logic out, // Output of the AND gate
    input logic a, // First input to the AND gate
    input logic b, // Second input to the AND gate
    input logic c // Third input to the AND gate
);
    // Fix: Replaced always @(*) with always_comb for combinational logic
    always_comb out = a & b & c; // Fix: Used bitwise AND operator to perform the AND operation
endmodule

// Define the 2-to-4 decoder module
module decoder_2to4 (
    input logic [1:0] in, // 2-bit input to the decoder
    input logic enable, // Enable signal for the decoder
    output logic [3:0] out // 4-bit output of the decoder
);
    // Create wires to hold the inverted inputs
    logic not_in1, not_in0; // Wires to hold the inverted inputs
    // Instantiate the NOT gates to invert the inputs
    not u_not_in1 (.out(not_in1), .in(in[1])); // Fix: Inverted in[1]
    not u_not_in0 (.out(not_in0), .in(in[0])); // Fix: Inverted in[0]

    // Instantiate the AND gates to perform the decoding
    logic and_out0, and_out1, and_out2, and_out3;
    and u_and_out0 (.out(and_out0), .a(not_in1), .b(not_in0), .c(enable)); // Fix: Implemented AND operation for out[0]
    and u_and_out1 (.out(and_out1), .a(not_in1), .b(in[0]), .c(enable)); // Fix: Implemented AND operation for out[1]
    and u_and_out2 (.out(and_out2), .a(in[1]), .b(not_in0), .c(enable)); // Fix: Implemented AND operation for out[2]
    and u_and_out3 (.out(and_out3), .a(in[1]), .b(in[0]), .c(enable)); // Fix: Implemented AND operation for out[3]

    // Fix: Added check for enable signal using always_comb
    always_comb begin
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