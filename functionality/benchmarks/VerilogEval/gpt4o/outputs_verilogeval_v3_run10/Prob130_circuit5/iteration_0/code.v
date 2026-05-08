module TopModule(
    input  [3:0] a, // 4-bit input a
    input  [3:0] b, // 4-bit input b
    input  [3:0] c, // 4-bit input c
    input  [3:0] d, // 4-bit input d
    input  [3:0] e, // 4-bit input e
    output reg [3:0] q // 4-bit output q
);

// Step 2: Implement a combinational logic block using a case statement
always @(*) begin
    case (c)
        4'b0000: q = b; // Step 3a: If c is 0, assign q to b
        4'b0001: q = e; // Step 3b: If c is 1, assign q to e
        4'b0010: q = a; // Step 3c: If c is 2, assign q to a
        4'b0011: q = d; // Step 3d: If c is 3, assign q to d
        default: q = 4'b1111; // Step 3e: If c is 4 to f, assign q to f
    endcase
end

endmodule