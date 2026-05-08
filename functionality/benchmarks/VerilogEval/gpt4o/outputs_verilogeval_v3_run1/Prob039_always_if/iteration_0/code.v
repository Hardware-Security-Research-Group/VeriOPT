module TopModule (
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Continuous Assignment Implementation
// Implementing the 2-to-1 mux logic for out_assign using assign statement
// If both sel_b1 and sel_b2 are true, choose b, otherwise choose a
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Procedural Implementation
// Implementing the 2-to-1 mux logic for out_always using an always block
always @(*) begin
    // Step 4: Sensitivity List
    // Include all inputs in the sensitivity list
    // Use if statement to determine the logic
    if (sel_b1 && sel_b2)
        out_always = b; // Choose b if both selectors are true
    else
        out_always = a; // Otherwise, choose a
end

endmodule