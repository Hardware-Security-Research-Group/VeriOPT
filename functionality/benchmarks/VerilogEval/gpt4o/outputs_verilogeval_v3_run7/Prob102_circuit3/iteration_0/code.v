module TopModule (
    input a,  // Step 1: Declare input port a
    input b,  // Step 1: Declare input port b
    input c,  // Step 1: Declare input port c
    input d,  // Step 1: Declare input port d
    output q  // Step 1: Declare output port q
);

// Step 2: Implement the combinational logic
// q = (b | d) & (a | c)
assign q = (b | d) & (a | c); // Step 3: Assign the logic expression to the output q

endmodule