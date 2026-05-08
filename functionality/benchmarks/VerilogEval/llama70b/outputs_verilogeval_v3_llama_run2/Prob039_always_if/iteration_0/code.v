// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Implement the 2-to-1 mux using assign statements
// Implement the mux logic using a conditional operator (?:)
// Assign the result to out_assign
assign out_assign = (sel_b1 && sel_b2) ? b : a; // Step 2: Assign statement implementation

// Step 3: Implement the 2-to-1 mux using a procedural if statement
// Use an always block to implement the procedural logic
always @(*) begin
    // Step 3: Procedural if statement implementation
    // Use an if statement to check the condition (both sel_b1 and sel_b2 are true)
    if (sel_b1 && sel_b2) begin
        // If the condition is true, assign b to out_always
        out_always = b;
    end else begin
        // Otherwise, assign a to out_always
        out_always = a;
    end
end

// Step 4: Combine the assign and always blocks
// No additional code needed, as both blocks are already implemented and connected to the output ports

endmodule