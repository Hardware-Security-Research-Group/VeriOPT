// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Implement the 2-to-1 mux using assign statements
// Use an assign statement to create a continuous assignment for out_assign
// Use a conditional expression (e.g., ternary operator) to choose between a and b based on the values of sel_b1 and sel_b2
assign out_assign = (sel_b1 && sel_b2) ? b : a; // Implementation of Step 2

// Step 3: Implement the 2-to-1 mux using a procedural if statement
// Use an always block to create a procedural assignment for out_always
always @(*) begin
    // Step 4: Define the logic for choosing between a and b
    // If both sel_b1 and sel_b2 are true, choose b
    // Otherwise, choose a
    if (sel_b1 && sel_b2) begin
        out_always = b; // Implementation of Step 3 and Step 4
    end else begin
        out_always = a; // Implementation of Step 3 and Step 4
    end
end

endmodule