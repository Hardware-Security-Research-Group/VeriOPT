// Step 1: Define the Module Interface
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output reg out_assign, // Declare out_assign as a reg
    output reg out_always // Declare out_always as a reg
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

// No additional fixes needed, the original code already declares out_always as a reg
// The issue was likely with the testbench code, not the TopModule itself

endmodule