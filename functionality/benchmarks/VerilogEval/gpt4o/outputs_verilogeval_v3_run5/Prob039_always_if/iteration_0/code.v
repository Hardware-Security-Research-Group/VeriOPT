module TopModule (
    input  a,
    input  b,
    input  sel_b1,
    input  sel_b2,
    output out_assign,
    output reg out_always
);

// Step 3: Mux Logic using Assign Statement
// Implementing the 2-to-1 mux logic using assign statement
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 4: Mux Logic using Procedural Block
// Implementing the 2-to-1 mux logic using an always block and procedural if statement
always @(*) begin
    if (sel_b1 && sel_b2)
        out_always = b;
    else
        out_always = a;
end

endmodule