// Step 1: Define the module and its ports
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Implement the 2-to-1 mux using assign statements
// If both sel_b1 and sel_b2 are true, assign b to out_assign; otherwise, assign a to out_assign
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Implement the 2-to-1 mux using a procedural if statement
// If both sel_b1 and sel_b2 are true, assign b to out_always; otherwise, assign a to out_always
always @(*) begin
    // Step 3: Implement the 2-to-1 mux using a procedural if statement
    if (sel_b1 && sel_b2) begin
        // If both sel_b1 and sel_b2 are true, assign b to out_always
        out_always = b;
    end else begin
        // Otherwise, assign a to out_always
        out_always = a;
    end
end

// Step 4: Combine the assign and always blocks
// The assign statement and the always block are now combined to complete the implementation of the TopModule

endmodule