// Implementation of the TopModule
// This module implements a digital circuit based on a given Karnaugh map
module TopModule(
    input c, // input 'c'
    input d, // input 'd'
    output [3:0] mux_in // output to the 4-to-1 multiplexer
);
    // Step 1: Analyze the Karnaugh map
    // The Karnaugh map is used to derive the implementation of the digital circuit
    // It provides the required output for each combination of inputs

    // Step 2: Determine the multiplexer inputs
    // The 4-to-1 multiplexer will have four inputs: mux_in[3:0]
    // Each input will correspond to a specific combination of the inputs 'a' and 'b'

    // Step 3: Implement the 2-to-1 multiplexers
    // These multiplexers are used to select between 0 and 1 based on 'c' and 'd'
    // Implementation step: implement the 2-to-1 multiplexers
    wire m1_out; // output of the 2-to-1 multiplexer for 'c'
    assign m1_out = (c) ? 1'b1 : 1'b0; // assign m1_out based on 'c'

    wire m2_out; // output of the 2-to-1 multiplexer for 'd'
    assign m2_out = (d) ? 1'b1 : 1'b0; // assign m2_out based on 'd'

    wire m3_out; // output of the 2-to-1 multiplexer for 'c' and 'd'
    assign m3_out = (c && d) ? 1'b1 : 1'b0; // assign m3_out based on 'c' and 'd'

    // Step 4: Assign the outputs of the 2-to-1 multiplexers to the inputs of the 4-to-1 multiplexer
    // These assign statements are the inputs to the 4-to-1 multiplexer
    // Implementation step: assign the outputs of the 2-to-1 multiplexers to the inputs of the 4-to-1 multiplexer
    assign mux_in[0] = 1'b0; // input to the 4-to-1 multiplexer for ab = 00
    assign mux_in[1] = m3_out; // input to the 4-to-1 multiplexer for ab = 01
    assign mux_in[2] = (c || d) ? 1'b1 : 1'b0; // input to the 4-to-1 multiplexer for ab = 11
    assign mux_in[3] = (c || d) ? 1'b1 : 1'b0; // input to the 4-to-1 multiplexer for ab = 10

    // Implementation step: handle edge cases
    // In this case, there are no edge cases to handle, as the Karnaugh map provides the required output for each combination of inputs

    // Implementation step: add comments explaining the purpose of the module and its inputs and outputs
    // This module implements a digital circuit based on a given Karnaugh map
    // The inputs are 'c' and 'd', and the output is mux_in[3:0]
endmodule