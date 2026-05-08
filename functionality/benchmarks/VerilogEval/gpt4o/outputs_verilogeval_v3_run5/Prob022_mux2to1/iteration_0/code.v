// Implementation of a 2-to-1 multiplexer as per the planner's steps

// Step 1: Declare the module 'TopModule' with specified input and output ports
module TopModule(
    input a,      // Input a
    input b,      // Input b
    input sel,    // Select signal
    output out    // Output of the multiplexer
);

// Step 2: Implement the multiplexer logic
// Use an assign statement to decide the output based on the select input
assign out = (sel == 1'b0) ? a : b;  // If sel is 0, select 'a'; if sel is 1, select 'b'

// The line above completes the multiplexer logic

endmodule