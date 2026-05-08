module TopModule(
    input  a,           // Step 1: Define input port 'a'
    input  b,           // Step 1: Define input port 'b'
    output out_assign,  // Step 1: Define output port 'out_assign'
    output reg out_alwaysblock // Step 1: Define output port 'out_alwaysblock'
);

    // Step 2: Implement AND gate using 'assign' statement
    assign out_assign = a & b;

    // Step 3: Implement AND gate using combinational 'always' block
    always @(*) begin
        out_alwaysblock = a & b;
    end

endmodule