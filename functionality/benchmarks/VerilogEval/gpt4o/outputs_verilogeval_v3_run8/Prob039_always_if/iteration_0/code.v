module TopModule (
    input a,
    input b,
    input sel_b1,
    input sel_b2,
    output out_assign,
    output reg out_always
);

    // Step 2: Implement the 2-to-1 mux using an assign statement
    assign out_assign = (sel_b1 && sel_b2) ? b : a;
    // Explanation: If both sel_b1 and sel_b2 are true, choose 'b', otherwise choose 'a'.

    // Step 3: Implement the 2-to-1 mux using a procedural if statement
    always @(*) begin
        if (sel_b1 && sel_b2) begin
            out_always = b;
        end else begin
            out_always = a;
        end
    end
    // Explanation: This always block checks the condition of sel_b1 and sel_b2,
    // and assigns 'b' or 'a' to out_always based on the condition.

endmodule