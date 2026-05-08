// TopModule: a combinational circuit that implements the logic q = (b || c) || (!a && d)
module TopModule(
    input  a,  // input a
    input  b,  // input b
    input  c,  // input c
    input  d,  // input d
    output reg q   // output q
);

// Fix suggested by evaluator: directly implement the correct logic for the output q
// using a single if-else statement
always @(*) begin
    // Check if (b || c) || (!a && d) is true, if so, set q to 1
    // This is the correct logic for the output q
    if ((b || c) || (!a && d)) begin
        q = 1'b1;  // set q to 1 if (b || c) || (!a && d) is true
    end else begin
        q = 1'b0;  // set q to 0 if (b || c) || (!a && d) is not true
    end
    // Previous code used separate if-else statements for (!a && d) and (b || c)
    // This revised code directly implements the correct logic for the output q
end

endmodule