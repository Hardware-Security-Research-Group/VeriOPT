module TopModule(
    input [3:0] a,  // 4-bit input a
    input [3:0] b,  // 4-bit input b
    input [3:0] c,  // 4-bit input c
    input [3:0] d,  // 4-bit input d
    input [3:0] e,  // 4-bit input e
    output reg [3:0] q // 4-bit output q
);

// Step 2: Use a case statement to define combinational logic based on the value of 'c'

always @(*) begin
    case (c)
        4'd0: q = b;   // Step 3: If 'c' is 0, assign 'b' to 'q'
        4'd1: q = e;   // Step 3: If 'c' is 1, assign 'e' to 'q'
        4'd2: q = a;   // Step 3: If 'c' is 2, assign 'a' to 'q'
        4'd3: q = d;   // Step 3: If 'c' is 3, assign 'd' to 'q'
        default: q = 4'hf; // Step 3: If 'c' is 4 or higher, assign 'f' to 'q'
    endcase
end

// Step 4: End the module

endmodule