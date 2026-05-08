// Step 1: Declare the module named 'TopModule'
module TopModule (
    input a,   // Input port 'a'
    input b,   // Input port 'b'
    output out // Output port 'out'
);

// Step 2: Implement the AND gate logic
// The output 'out' is assigned the result of the AND operation between inputs 'a' and 'b'
assign out = a & b;

// Step 3: Module closure
endmodule