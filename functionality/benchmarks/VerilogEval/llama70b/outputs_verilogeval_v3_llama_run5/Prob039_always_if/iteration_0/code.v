module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 1: Define the module and its interface
// The module is defined with the name TopModule and the required input and output ports.

// Step 2: Implement the 2-to-1 mux using assign statements
// This step implements the 2-to-1 mux logic using an assign statement.
assign out_assign = (sel_b1 && sel_b2) ? b : a; // Step 4: Write the assign statement for out_assign
// The assign statement uses the ternary operator to choose between a and b based on the values of sel_b1 and sel_b2.

// Step 3: Implement the 2-to-1 mux using a procedural if statement
// This step implements the 2-to-1 mux logic using a procedural if statement in an always block.
always @(*) begin
    // Step 5: Write the always block for out_always
    // This step writes the always block to implement the 2-to-1 mux logic for out_always.
    if (sel_b1 && sel_b2) begin
        // If both sel_b1 and sel_b2 are true, choose b.
        out_always = b;
    end else begin
        // Otherwise, choose a.
        out_always = a;
    end
end

endmodule