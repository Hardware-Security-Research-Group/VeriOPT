module TopModule (
    input in1,  // Input port in1
    input in2,  // Input port in2
    output out  // Output port out
);

// Step 2: Internal Wire Declaration
// Declare an internal wire to hold the inverted value of in2
wire not_in2;

// Step 3: Inversion Logic
// Use a NOT gate to invert in2 and assign it to not_in2
assign not_in2 = ~in2;

// Step 4: AND Gate Logic
// Connect in1 and not_in2 to an AND gate and assign the result to out
assign out = in1 & not_in2;

endmodule