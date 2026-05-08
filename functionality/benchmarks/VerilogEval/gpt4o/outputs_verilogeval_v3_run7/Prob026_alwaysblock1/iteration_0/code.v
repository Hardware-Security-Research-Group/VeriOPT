module TopModule(
    input a,         // Step 2: Specify input port 'a'
    input b,         // Step 2: Specify input port 'b'
    output out_assign,       // Step 3: Specify output port 'out_assign'
    output reg out_alwaysblock // Step 3: Specify output port 'out_alwaysblock'
);

    // Step 4: Implement AND gate using assign statement
    assign out_assign = a & b; // Sub-step 4a: Perform bitwise AND on 'a' and 'b'

    // Step 5: Implement AND gate using combinational always block
    always @(*) begin // Sub-step 5a: Always block sensitive to changes in 'a' and 'b'
        out_alwaysblock = a & b; // Sub-step 5b: Perform AND operation and assign to 'out_alwaysblock'
    end

endmodule // Step 6: End of module