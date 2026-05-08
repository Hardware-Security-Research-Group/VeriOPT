module TopModule (
    input [3:0] a,  // 4-bit input a
    input [3:0] b,  // 4-bit input b
    input [3:0] c,  // 4-bit input c
    input [3:0] d,  // 4-bit input d
    input [3:0] e,  // 4-bit input e
    output reg [3:0] q  // 4-bit output q
);

// Step 2: Implement the combinational logic using a case statement
always @(*) begin
    // Step 3: Use a case statement to determine the output q based on the value of c
    case (c)
        4'd0: q = b;         // When c is 0, q = b
        4'd1: q = e;         // When c is 1, q = e
        4'd2: q = a;         // When c is 2, q = a
        4'd3: q = d;         // When c is 3, q = d
        default: q = 4'hf;   // Step 4: Default case handles c values from 4 to f, q = f
    endcase
end

endmodule