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
// Using the assign statement to create a continuous assignment for out_assign
assign out_assign = (sel_b1 && sel_b2) ? b : a; // If both sel_b1 and sel_b2 are true, choose b; otherwise, choose a

// Step 3: Implement the 2-to-1 mux using a procedural if statement
// Using an always block to create a procedural assignment for out_always
always @(*) begin
    // Inside the always block, using an if statement to implement the logic to choose between a and b
    if (sel_b1 && sel_b2) begin
        // If both sel_b1 and sel_b2 are true, assign b to out_always
        out_always = b;
    end else begin
        // Otherwise, assign a to out_always
        out_always = a;
    end
end

// Step 4: Combine the assign and always blocks into the TopModule
// No additional code needed, as the assign and always blocks are already inside the TopModule

endmodule