// Step 1: Declare the Module
module TopModule (
    input in,   // 1a. Declare input port
    output out  // 1b. Declare output port
);

// Step 2: Connect the Input to the Output
assign out = in; // 2a. Use an assign statement to connect input to output

endmodule