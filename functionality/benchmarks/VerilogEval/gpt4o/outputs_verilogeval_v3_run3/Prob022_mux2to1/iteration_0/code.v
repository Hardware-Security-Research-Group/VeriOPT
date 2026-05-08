module TopModule (
    input a,     // Step 1b: Declare input port 'a'
    input b,     // Step 1b: Declare input port 'b'
    input sel,   // Step 1b: Declare input port 'sel'
    output out   // Step 1c: Declare output port 'out'
);

// Step 2: Implement the Multiplexer Logic
// Step 2a: Use a conditional operator to assign the correct input to 'out' based on 'sel'
assign out = (sel == 1'b0) ? a : b;

endmodule // Step 3a: End the module