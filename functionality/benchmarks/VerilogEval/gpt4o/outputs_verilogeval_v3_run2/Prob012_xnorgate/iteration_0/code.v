module TopModule(
    input a,   // Input port a
    input b,   // Input port b
    output out // Output port out
);

    // Step 2a: Implement the XNOR logic using Verilog XNOR operator
    assign out = ~(a ^ b); // Step 2b: Assign the result of the XNOR operation to output

endmodule // Step 3a: End the module