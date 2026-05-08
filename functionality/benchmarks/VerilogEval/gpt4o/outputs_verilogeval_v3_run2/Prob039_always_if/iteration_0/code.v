module TopModule (
    input a,
    input b,
    input sel_b1,
    input sel_b2,
    output out_assign,
    output reg out_always
);

    // Step 2: Implement the 2-to-1 MUX logic using an assign statement for out_assign
    // Choose b if both sel_b1 and sel_b2 are true, otherwise choose a
    assign out_assign = (sel_b1 && sel_b2) ? b : a;

    // Step 3: Implement the 2-to-1 MUX logic using an always block with procedural if statement for out_always
    // Step 4: Sensitivity list includes a, b, sel_b1, and sel_b2
    always @ (a, b, sel_b1, sel_b2) begin
        if (sel_b1 && sel_b2) begin
            out_always = b; // Choose b if both sel_b1 and sel_b2 are true
        end else begin
            out_always = a; // Otherwise, choose a
        end
    end

endmodule