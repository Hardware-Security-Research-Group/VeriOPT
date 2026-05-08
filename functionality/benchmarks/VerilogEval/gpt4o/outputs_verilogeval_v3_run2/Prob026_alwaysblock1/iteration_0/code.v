module TopModule (
    input a,          // Step 1: Input port 'a'
    input b,          // Step 1: Input port 'b'
    output out_assign, // Step 1: Output port 'out_assign'
    output reg out_alwaysblock // Step 1: Output port 'out_alwaysblock' declared as reg for use in always block
);

// Step 2: AND Gate using Assign Statement
assign out_assign = a & b; // Perform AND operation on 'a' and 'b' and assign to 'out_assign'

// Step 3: AND Gate using Combinational Always Block
always @(*) begin
    out_alwaysblock = a & b; // Perform AND operation on 'a' and 'b' inside an always block and assign to 'out_alwaysblock'
end

// Step 4: End Module
endmodule