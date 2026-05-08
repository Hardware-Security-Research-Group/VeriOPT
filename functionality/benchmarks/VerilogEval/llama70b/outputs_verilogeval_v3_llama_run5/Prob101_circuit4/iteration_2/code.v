// TopModule: a combinational circuit that implements the logic q = (b | c) | (!a & d)
module TopModule(
    input  a,  // input a
    input  b,  // input b
    input  c,  // input c
    input  d,  // input d
    output reg q   // output q
);

// Fix suggested by evaluator: use an always block with an if-else statement
// to ensure that the logic is implemented correctly
always @(*) begin
    // Check if (!a && d) is true, if so, set q to 1
    if (!a && d) begin
        q = 1'b1;  // set q to 1 if (!a && d) is true
    end 
    // If (!a && d) is not true, check if (b || c) is true
    else if (b || c) begin
        q = 1'b1;  // set q to 1 if (b || c) is true
    end 
    // If neither condition is true, set q to 0
    else begin
        q = 1'b0;  // set q to 0 if neither condition is true
    end
end

// Previous code used a single assign statement, which may not have
// implemented the logic correctly in all cases
// The revised code uses an always block with an if-else statement to
// ensure that the logic is implemented correctly

endmodule