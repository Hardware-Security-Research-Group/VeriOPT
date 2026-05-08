module TopModule (
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 2: Implement the MUX using Assign Statements
// - Use an `assign` statement to implement the logic for `out_assign`.
// - The output `out_assign` should be `b` if both `sel_b1` and `sel_b2` are true; otherwise, it should be `a`.
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Implement the MUX using a Procedural If Statement
// - Use an `always` block to implement the logic for `out_always`.
// - The output `out_always` should follow the same logic: assign `b` if both `sel_b1` and `sel_b2` are true; otherwise, assign `a`.
// - Use a procedural `if` statement within the `always` block to determine the output.
always @(*) begin
    if (sel_b1 && sel_b2) begin
        out_always = b;
    end else begin
        out_always = a;
    end
end

endmodule