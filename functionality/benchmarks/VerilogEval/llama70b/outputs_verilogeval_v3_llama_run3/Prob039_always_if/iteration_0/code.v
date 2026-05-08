// Step 1: Module Declaration
module TopModule(
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Continuous Assignment
// Implement a 2-to-1 mux using assign statement
// Choose b if both sel_b1 and sel_b2 are true, otherwise choose a
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Procedural Assignment
// Implement the same 2-to-1 mux using a procedural if statement
always @(*) begin
    // Step 4: Implementation of Mux Logic
    // If both sel_b1 and sel_b2 are true, choose b, otherwise choose a
    if (sel_b1 && sel_b2) begin
        out_always = b;
    end else begin
        out_always = a;
    end
end

endmodule