module TopModule(
    input [255:0] in,  // Step 1: Declare 256-bit input vector
    input [7:0] sel,   // Step 1: Declare 8-bit select input
    output out         // Step 1: Declare 1-bit output
);
    
    // Step 2 & 3: Multiplexer Logic and Output Assignment
    // Use 'assign' to map the selected bit from 'in' to 'out'
    assign out = in[sel];  // Select the bit from 'in' based on the 'sel' value

endmodule