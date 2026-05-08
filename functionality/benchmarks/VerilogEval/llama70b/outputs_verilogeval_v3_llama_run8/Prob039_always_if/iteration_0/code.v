module TopModule(
    input a,
    input b,
    input sel_b1,
    input sel_b2,
    output out_assign,
    output reg out_always
);

// Step 1: Declare the module (already done)

// Step 2: Implement the 2-to-1 mux using assign statements
// Use a conditional assign statement to choose between a and b based on the values of sel_b1 and sel_b2
assign out_assign = (sel_b1 && sel_b2) ? b : a; // If both sel_b1 and sel_b2 are true, assign b to out_assign. Otherwise, assign a to out_assign.

// Step 3: Implement the 2-to-1 mux using a procedural if statement
// Use an always block to implement the 2-to-1 mux using a procedural if statement
always @(*) begin
    // If both sel_b1 and sel_b2 are true, assign b to out_always. Otherwise, assign a to out_always.
    if (sel_b1 && sel_b2) begin
        out_always = b;
    end else begin
        out_always = a;
    end
end

endmodule