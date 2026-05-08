// Step 1: Define the 2-to-1 Multiplexer Module
module mux2to1 (
    input  in0, 
    input  in1, 
    input  sel, 
    output out
);
    // Step 2: Implement the 2-to-1 Multiplexer Logic
    // Use a simple conditional statement to assign the value of out to either in0 or in1 based on the value of sel
    assign out = (sel) ? in1 : in0;
endmodule

// Step 3: Define the 4-to-1 Multiplexer Module
module mux_4to1 (
    input  [3:0] in,
    input  [1:0] sel,
    output       out
);
    // Step 4: Instantiate the 2-to-1 Multiplexers Inside the 4-to-1 Multiplexer
    // u0: selects between in[0] and in[1], driven by sel[0]
    // u1: selects between in[2] and in[3], driven by sel[0]
    // u2: selects between the outputs of u0 and u1, driven by sel[1]
    wire out_u0, out_u1;
    mux2to1 u0 (.in0(in[0]), .in1(in[1]), .sel(sel[0]), .out(out_u0)); // Instantiate u0
    mux2to1 u1 (.in0(in[2]), .in1(in[3]), .sel(sel[0]), .out(out_u1)); // Instantiate u1
    mux2to1 u2 (.in0(out_u0), .in1(out_u1), .sel(sel[1]), .out(out));  // Instantiate u2 and connect to out
    
    // Step 5: Connect the Outputs of the 2-to-1 Multiplexers to Form the 4-to-1 Multiplexer
    // The connections are already made in the instantiation of u0, u1, and u2
endmodule