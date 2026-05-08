module TopModule (
    input a,    // Step 1: Declare input port 'a'
    input b,    // Step 1: Declare input port 'b'
    output out  // Step 1: Declare output port 'out'
);

    // Step 2: Implement the XNOR operation
    // The XNOR operation is performed using the '^~' operator in Verilog
    // This will output '1' when both inputs are equal, otherwise '0'
    assign out = a ^~ b; // Step 3: Assign the result of the XNOR operation to 'out'

endmodule