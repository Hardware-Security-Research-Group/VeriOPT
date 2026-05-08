// Step 1: Define the module interface
// Define the module name as 'TopModule'
module TopModule(
    // Declare the input ports 'a' and 'b' as 1-bit inputs
    input a,  
    input b,  
    // Declare the output port 'out' as a 1-bit output
    output out  
);

// Step 2: Implement the AND gate logic
// Using assign statement for combinational logic
// Assign the result of the AND operation between 'a' and 'b' to the output port 'out'
assign out = a && b;  // AND operation between a and b

// No need for an always block in this case since it's a simple combinational logic

endmodule