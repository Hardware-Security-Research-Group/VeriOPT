module TopModule (
    input wire a,
    input wire b,
    input wire sel_b1,
    input wire sel_b2,
    output wire out_assign,
    output reg out_always
);

// Step 2: Implement the 2-to-1 MUX using an assign statement
// 2.1 & 2.2: Use an assign statement for continuous assignment based on sel_b1 and sel_b2
assign out_assign = (sel_b1 && sel_b2) ? b : a;

// Step 3: Implement the 2-to-1 MUX using a procedural if statement
// 3.1 & 3.2: Declare a reg type for out_always and create an always block sensitive to input changes
always @(*) begin
    // 3.3: Implement the if statement for the 2-to-1 MUX logic
    if (sel_b1 && sel_b2) begin
        out_always = b;
    end else begin
        out_always = a;
    end
end

endmodule