module TopModule (
    input [2:0] in,  // Step 2: Declare input port 'in' as a 3-bit vector
    output [1:0] out // Step 2: Declare output port 'out' as a 2-bit vector
);

    // Step 3: Logic for Population Count
    // Step 3a: Calculate the number of '1's in the input vector 'in'
    assign out = in[2] + in[1] + in[0]; // Step 3b: Use binary addition to sum up all '1' bits

    // Step 4: The result is directly assigned to the output port 'out'
    
endmodule