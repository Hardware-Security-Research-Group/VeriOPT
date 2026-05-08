// Step 1: Declare the module named 'TopModule'
module TopModule (
    output out // Step 2: Declare the output port 'out' as a 1-bit signal
);

// Step 3: Drive the output 'out' to always be 0
assign out = 1'b0;

endmodule