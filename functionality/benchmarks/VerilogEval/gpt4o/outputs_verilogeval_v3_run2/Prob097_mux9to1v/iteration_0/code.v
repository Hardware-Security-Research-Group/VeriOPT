module TopModule (
    input [15:0] a,
    input [15:0] b,
    input [15:0] c,
    input [15:0] d,
    input [15:0] e,
    input [15:0] f,
    input [15:0] g,
    input [15:0] h,
    input [15:0] i,
    input [3:0] sel,
    output reg [15:0] out
);

// Step 2: Multiplexer Logic
// Implement the multiplexer logic using a combinational always block
always @(*) begin
    case (sel)
        4'b0000: out = a; // sel = 0, choose input a
        4'b0001: out = b; // sel = 1, choose input b
        4'b0010: out = c; // sel = 2, choose input c
        4'b0011: out = d; // sel = 3, choose input d
        4'b0100: out = e; // sel = 4, choose input e
        4'b0101: out = f; // sel = 5, choose input f
        4'b0110: out = g; // sel = 6, choose input g
        4'b0111: out = h; // sel = 7, choose input h
        4'b1000: out = i; // sel = 8, choose input i
        default: out = 16'hFFFF; // sel = 9 to 15, set all bits to '1'
    endcase
end

endmodule