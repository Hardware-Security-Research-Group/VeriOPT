module TopModule(
    input [15:0] a,  // 16-bit input a
    input [15:0] b,  // 16-bit input b
    input [15:0] c,  // 16-bit input c
    input [15:0] d,  // 16-bit input d
    input [15:0] e,  // 16-bit input e
    input [15:0] f,  // 16-bit input f
    input [15:0] g,  // 16-bit input g
    input [15:0] h,  // 16-bit input h
    input [15:0] i,  // 16-bit input i
    input [3:0] sel, // 4-bit selection input
    output reg [15:0] out // 16-bit output
);

    // Step 3: Multiplexer Logic with case statement
    always @(*) begin
        case (sel)
            4'b0000: out = a;  // sel=0, choose a
            4'b0001: out = b;  // sel=1, choose b
            4'b0010: out = c;  // sel=2, choose c
            4'b0011: out = d;  // sel=3, choose d
            4'b0100: out = e;  // sel=4, choose e
            4'b0101: out = f;  // sel=5, choose f
            4'b0110: out = g;  // sel=6, choose g
            4'b0111: out = h;  // sel=7, choose h
            4'b1000: out = i;  // sel=8, choose i
            default: out = 16'hFFFF; // sel=9 to 15, set all bits to '1'
        endcase
    end

endmodule