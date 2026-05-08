// Step 1: Declare the Module
module TopModule(
    // Declare input ports
    input x,  
    input y,  
    // Declare output port
    output z  
);

// Step 2: Implement the Boolean Function
// Step 3: Assign the Output
// Step 4: Write the Verilog Code
// Implement the boolean function z = (x^y) & x
// Use the ^ operator for XOR (exclusive OR) and the & operator for AND
assign z = (x ^ y) & x;  // assign the result of the boolean function to the output port z

endmodule