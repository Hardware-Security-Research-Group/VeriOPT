module TopModule (
    input a,
    input b,
    output out_assign,
    output reg out_alwaysblock
);

// Step 2: Implementing AND Gate with `assign` Statement
// Use an assign statement to perform the AND operation and assign the result to out_assign
assign out_assign = a & b;

// Step 3: Implementing AND Gate with `always` Block
// Use a combinational always block to perform the AND operation and assign the result to out_alwaysblock
always @(*) begin
    out_alwaysblock = a & b;
end

endmodule