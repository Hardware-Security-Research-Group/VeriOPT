module TopModule (
    input  [15:0] a,  // 16-bit input
    input  [15:0] b,  // 16-bit input
    input  [15:0] c,  // 16-bit input
    input  [15:0] d,  // 16-bit input
    input  [15:0] e,  // 16-bit input
    input  [15:0] f,  // 16-bit input
    input  [15:0] g,  // 16-bit input
    input  [15:0] h,  // 16-bit input
    input  [15:0] i,  // 16-bit input
    input  [3:0]  sel, // 4-bit select input
    output reg [15:0] out // 16-bit output
);

    // Step 3: Implement the Multiplexer Logic
    always @(*) begin
        case (sel)
            4'b0000: out = a; // Substep 3.1: When sel is 0, output a
            4'b0001: out = b; // Substep 3.2: When sel is 1, output b
            4'b0010: out = c; // Substep 3.3: When sel is 2, output c
            4'b0011: out = d; // Substep 3.4: When sel is 3, output d
            4'b0100: out = e; // Substep 3.5: When sel is 4, output e
            4'b0101: out = f; // Substep 3.6: When sel is 5, output f
            4'b0110: out = g; // Substep 3.7: When sel is 6, output g
            4'b0111: out = h; // Substep 3.8: When sel is 7, output h
            4'b1000: out = i; // Substep 3.9: When sel is 8, output i
            default: out = 16'b1111_1111_1111_1111; // Substep 3.10: When sel is 9 to 15, output all 1's
        endcase
    end

endmodule