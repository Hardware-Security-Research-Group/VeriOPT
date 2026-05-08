// Step 1: Declaration of Module and Ports
module TopModule(
    input  a,  // input port a
    input  b,  // input port b
    input  c,  // input port c
    input  d,  // input port d
    output out,  // output port out
    output out_n  // output port out_n
);

// Step 2: Declaration of Intermediate Wires
wire and_out1;  // intermediate wire for AND gate 1 output
wire and_out2;  // intermediate wire for AND gate 2 output

// Step 3: Implementation of AND Gates
// Implementation of first AND gate
assign and_out1 = a & b;  // AND operation between a and b
// Implementation of second AND gate
assign and_out2 = c & d;  // AND operation between c and d

// Step 4: Implementation of OR Gate
assign out = and_out1 | and_out2;  // OR operation between and_out1 and and_out2

// Step 5: Implementation of NOT Gate
assign out_n = ~out;  // NOT operation on out

endmodule