module TopModule (
    input [3:0] a,  // 4-bit input 'a'
    input [3:0] b,  // 4-bit input 'b'
    input [3:0] c,  // 4-bit input 'c'
    input [3:0] d,  // 4-bit input 'd'
    input [3:0] e,  // 4-bit input 'e'
    output reg [3:0] q  // 4-bit output 'q'
);

// Step 2: Implement the combinational logic using a case statement
// Step 3: Define the case statement to handle each possible value of 'c'
always @(*) begin
    case (c)
        4'b0000: q = b;       // Case 0: Assign 'q' the value of 'b'
        4'b0001: q = e;       // Case 1: Assign 'q' the value of 'e'
        4'b0010: q = a;       // Case 2: Assign 'q' the value of 'a'
        4'b0011: q = d;       // Case 3: Assign 'q' the value of 'd'
        default: q = 4'b1111; // Default case: Assign 'q' the value '4'b1111'
    endcase
end

endmodule