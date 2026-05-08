// Step 1: Module Declaration
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Assign Statement Implementation
// Using an assign statement to implement the 2-to-1 multiplexer logic
assign out_assign = (sel_b1 && sel_b2) ? b : a; // If both sel_b1 and sel_b2 are true, choose b; otherwise, choose a

// Step 3: Always Block Implementation
// Using an always block to implement the 2-to-1 multiplexer logic
always @(*) begin
    // If both sel_b1 and sel_b2 are true, assign the value of b to out_always; otherwise, assign the value of a to out_always
    if (sel_b1 && sel_b2) begin
        out_always = b;
    end else begin
        out_always = a;
    end
end

// Step 4: Combining the Implementations
// The module now combines both the assign statement and always block implementations

endmodule