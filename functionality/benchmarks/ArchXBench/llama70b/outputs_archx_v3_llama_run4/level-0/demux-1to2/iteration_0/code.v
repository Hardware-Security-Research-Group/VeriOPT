// Define a NOT gate module
module not #(parameter WIDTH = 1) (output reg [WIDTH-1:0] out, input [WIDTH-1:0] in);
    // Implementation of the NOT gate
    always @(*) begin
        out = ~in;
    end
endmodule

// Define an AND gate module
module and #(parameter WIDTH = 1) (output reg [WIDTH-1:0] out, input [WIDTH-1:0] in1, input [WIDTH-1:0] in2);
    // Implementation of the AND gate
    always @(*) begin
        out = in1 & in2;
    end
endmodule

// 1-to-2 Demultiplexer
module demux_1to2 (
    input  in,
    input  sel,
    output out0,
    output out1
);
    // Step 1: Define the Module and Ports
    // Module demux_1to2 with input ports in and sel, and output ports out0 and out1

    // Step 2: Implement the Logic for out0
    // out0 should be active when sel is 0
    // Use a NOT gate to invert the sel signal
    wire sel_inv; // Declare a wire for the inverted sel signal
    not #(.WIDTH(1)) u_not(sel_inv, sel); // Instantiate a NOT gate

    // Step 3: Implement the Logic for out1
    // out1 should be active when sel is 1
    // Use an AND gate to combine the in signal with the sel signal

    // Step 4: Instantiate the Gates
    // Instantiate two AND gates to implement the logic for out0 and out1
    and #(.WIDTH(1)) u_and_out0(out0, in, sel_inv); // Instantiate an AND gate for out0
    and #(.WIDTH(1)) u_and_out1(out1, in, sel); // Instantiate an AND gate for out1

    // Step 5: Connect the Gates
    // Connect the in signal to both AND gates
    // Connect the inverted sel signal to the AND gate for out0
    // Connect the sel signal to the AND gate for out1
    // Connect the output of the AND gates to the out0 and out1 ports

    // Step 6: Define the Module Implementation
    // Use the instantiated gates to define the implementation of the demux_1to2 module
endmodule