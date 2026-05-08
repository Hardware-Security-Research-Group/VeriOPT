// Step 1: Define the Module Interface
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output out_always
);

// Step 2: Implement the 2-to-1 Mux using Assign Statement
// Implement the 2-to-1 mux logic using an assign statement
// Choose b if both sel_b1 and sel_b2 are true, otherwise choose a
assign out_assign = (sel_b1 && sel_b2) ? b : a; // Implementation of 2-to-1 mux using assign statement

// Step 3: Implement the 2-to-1 Mux using Procedural If Statement
// Use an always block with a procedural if statement to implement the 2-to-1 mux logic
// Choose b if both sel_b1 and sel_b2 are true, otherwise choose a
always @(*) begin
    // Implementation of 2-to-1 mux using procedural if statement
    if (sel_b1 && sel_b2) begin
        out_always = b; // Choose b if both sel_b1 and sel_b2 are true
    end else begin
        out_always = a; // Otherwise, choose a
    end
end

// Step 4: Combine the Implementations
// The implementations are already combined in the above code

endmodule