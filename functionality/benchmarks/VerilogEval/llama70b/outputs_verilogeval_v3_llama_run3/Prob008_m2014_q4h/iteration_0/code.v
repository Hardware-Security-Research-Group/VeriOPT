// Step 1: Declare the module
module TopModule(
    // Declare input port 'in'
    input in,
    // Declare output port 'out'
    output out
);

// Step 2: Assign the output port
// Assign the value of 'in' to 'out' combinationally
// Using the assign statement to assign the value of 'in' to 'out'
assign out = in;

// Alternative implementation using always block
// always @(*) begin
//     // Step 2: Assign the output port
//     // Assign the value of 'in' to 'out' combinationally
//     out = in;
// end

endmodule