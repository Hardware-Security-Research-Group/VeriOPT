module TopModule (
    input a,            // Step 1: Input 'a'
    input b,            // Step 1: Input 'b'
    output out_assign,  // Step 1: Output 'out_assign' for assign statement
    output reg out_alwaysblock // Step 1: Output 'out_alwaysblock' for always block
);

// Step 2: Assign Statement
// Implementing AND operation using assign statement
assign out_assign = a & b;

// Step 3: Combinational Always Block
// Implementing AND operation using an always block
always @(*) begin
    // Step 3-4: Perform AND operation inside always block
    out_alwaysblock = a & b;
end

// Step 5: End Module
endmodule