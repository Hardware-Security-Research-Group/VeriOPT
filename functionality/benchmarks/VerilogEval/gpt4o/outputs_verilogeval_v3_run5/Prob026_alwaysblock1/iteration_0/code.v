module TopModule (
    input  a,            // Input port a
    input  b,            // Input port b
    output out_assign,   // Output port for assign statement
    output reg out_alwaysblock // Output port for always block
);

// Step 3: Implement AND gate using assign statement
assign out_assign = a & b; // Perform logical AND on inputs a and b

// Step 4: Implement AND gate using always block
always @(*) begin
    out_alwaysblock = a & b; // Perform logical AND on inputs a and b
end

endmodule