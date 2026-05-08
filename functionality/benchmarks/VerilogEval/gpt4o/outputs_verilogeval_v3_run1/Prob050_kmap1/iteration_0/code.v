module TopModule (
    input a,
    input b,
    input c,
    output out
);

    // Step 2: Implement the logic
    // The Boolean expression is: out = (b & ~c) | (b & c) | (~b & c) | (~b & ~c & a)

    // Step 3: Assign the output
    assign out = (b & ~c) | (b & c) | (~b & c) | (~b & ~c & a);

endmodule