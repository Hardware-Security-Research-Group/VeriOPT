module TopModule(
    input [2:0] vec,         // Step 1: Declare the module TopModule with input port vec (3 bits)
    output [2:0] outv,       // Step 2: Declare the output port outv (3 bits)
    output o2,               // Step 2: Declare 1-bit output port o2
    output o1,               // Step 2: Declare 1-bit output port o1
    output o0                // Step 2: Declare 1-bit output port o0
);

    // Step 3: Assign the input vector vec to the output vector outv
    assign outv = vec;

    // Step 4: Assign individual bits of the input vector vec to the corresponding output ports
    assign o0 = vec[0];      // Connect o0 to position 0 of vec
    assign o1 = vec[1];      // Connect o1 to position 1 of vec
    assign o2 = vec[2];      // Connect o2 to position 2 of vec

endmodule