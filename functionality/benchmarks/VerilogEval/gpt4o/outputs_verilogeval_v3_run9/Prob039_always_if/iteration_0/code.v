module TopModule (
    input a,            // 1-bit input 'a'
    input b,            // 1-bit input 'b'
    input sel_b1,       // 1-bit input 'sel_b1'
    input sel_b2,       // 1-bit input 'sel_b2'
    output out_assign,  // 1-bit output 'out_assign' for assign-based MUX
    output reg out_always // 1-bit output 'out_always' for always block-based MUX
);

// Step 2: Implement the MUX using `assign` Statement
// Use an assign statement to choose between inputs 'a' and 'b'
// If both sel_b1 and sel_b2 are true, choose 'b'. Otherwise, choose 'a'.
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Implement the MUX using `always` Block
// Declare an always block that executes whenever inputs change
always @(*) begin
    // If both sel_b1 and sel_b2 are true, set out_always to 'b'
    // Otherwise, set out_always to 'a'
    if (sel_b1 && sel_b2) begin
        out_always = b;
    end else begin
        out_always = a;
    end
end

endmodule