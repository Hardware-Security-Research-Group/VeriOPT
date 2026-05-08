module TopModule (
    input [15:0] a,  // 16-bit input a
    input [15:0] b,  // 16-bit input b
    input [15:0] c,  // 16-bit input c
    input [15:0] d,  // 16-bit input d
    input [15:0] e,  // 16-bit input e
    input [15:0] f,  // 16-bit input f
    input [15:0] g,  // 16-bit input g
    input [15:0] h,  // 16-bit input h
    input [15:0] i,  // 16-bit input i
    input [3:0] sel, // 4-bit selector
    output reg [15:0] out // 16-bit output
);

// Step 2: Multiplexer Logic
always @(*) begin
    case (sel)
        4'd0: out = a;  // sel=0 chooses input a
        4'd1: out = b;  // sel=1 chooses input b
        4'd2: out = c;  // sel=2 chooses input c
        4'd3: out = d;  // sel=3 chooses input d
        4'd4: out = e;  // sel=4 chooses input e
        4'd5: out = f;  // sel=5 chooses input f
        4'd6: out = g;  // sel=6 chooses input g
        4'd7: out = h;  // sel=7 chooses input h
        4'd8: out = i;  // sel=8 chooses input i
        default: out = 16'hFFFF; // sel=9 to 15 sets all output bits to '1'
    endcase
end

endmodule