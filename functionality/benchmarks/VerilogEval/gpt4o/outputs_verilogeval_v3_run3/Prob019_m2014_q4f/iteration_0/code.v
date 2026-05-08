module TopModule(
    input in1,   // Step 2: Declare input in1
    input in2,   // Step 2: Declare input in2
    output out   // Step 3: Declare output out
);

// Step 4: Inversion Logic - Invert the input in2
wire in2_not;
not u1 (in2_not, in2);

// Step 5: AND Gate Logic - Perform AND operation on in1 and inverted in2
and u2 (out, in1, in2_not);

endmodule // Step 6: End Module