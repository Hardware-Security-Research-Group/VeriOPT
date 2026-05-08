module TopModule (
    input [99:0] a,      // Step 2: Declare 'a' as a 100-bit input vector
    input [99:0] b,      // Step 2: Declare 'b' as a 100-bit input vector
    input sel,           // Step 2: Declare 'sel' as a 1-bit input
    output [99:0] out    // Step 2: Declare 'out' as a 100-bit output vector
);

    // Step 3: Implement the 2-1 multiplexer logic
    assign out = (sel == 0) ? a : b;

endmodule