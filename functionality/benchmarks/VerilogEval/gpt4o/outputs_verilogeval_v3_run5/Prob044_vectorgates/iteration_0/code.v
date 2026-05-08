// Implementation of the TopModule as per the planner's steps

module TopModule(
    input [2:0] a,             // Step 1.2: Define 3-bit wide input port 'a'
    input [2:0] b,             // Step 1.2: Define 3-bit wide input port 'b'
    output [2:0] out_or_bitwise, // Step 1.3: Define 3-bit wide output port 'out_or_bitwise'
    output out_or_logical,     // Step 1.3: Define 1-bit output port 'out_or_logical'
    output [5:0] out_not       // Step 1.3: Define 6-bit wide output port 'out_not'
);
    
    // Step 2: Implement the Bitwise OR Operation
    // Step 2.1: Perform a bitwise OR between inputs 'a' and 'b'
    assign out_or_bitwise = a | b; // Step 2.2: Assign result to 'out_or_bitwise'
    
    // Step 3: Implement the Logical OR Operation
    // Step 3.1: Perform a logical OR between inputs 'a' and 'b'
    assign out_or_logical = |a || |b; // Step 3.2: Assign result to 'out_or_logical'
    
    // Step 4: Implement the NOT Operation
    // Step 4.1: Perform a bitwise NOT on input 'b'
    assign out_not[5:3] = ~b; // Step 4.2: Assign result to upper half of 'out_not' (bits [5:3])
    
    // Step 4.3: Perform a bitwise NOT on input 'a'
    assign out_not[2:0] = ~a; // Step 4.4: Assign result to lower half of 'out_not' (bits [2:0])
    
endmodule