module TopModule (
    input a,   // Step 1: Declare input 'a'
    input b,   // Step 1: Declare input 'b'
    output q   // Step 1: Declare output 'q'
);

    // Step 2: Implement combinational logic using an AND gate
    assign q = a & b; // 'q' is 1 when both 'a' and 'b' are 1

    // Step 3: Connect inputs 'a' and 'b' to AND gate, and connect result to 'q'
    // This is done by the assign statement above

endmodule