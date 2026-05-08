module TopModule (
    input a,   // Step 1: Input port 'a'
    input b,   // Step 1: Input port 'b'
    output out // Step 1: Output port 'out'
);

    // Step 2: Logic Implementation
    // Implementing NOR logic: out = ~(a | b)
    assign out = ~(a | b); // Step 3: Output Assignment

endmodule