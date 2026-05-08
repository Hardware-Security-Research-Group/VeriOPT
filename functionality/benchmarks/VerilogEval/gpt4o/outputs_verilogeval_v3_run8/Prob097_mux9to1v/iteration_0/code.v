module TopModule(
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

    // Step 2: Implement Multiplexer Logic
    always @* begin
        case (sel)
            4'd0: out = a; // sel = 0 maps to input a
            4'd1: out = b; // sel = 1 maps to input b
            4'd2: out = c; // sel = 2 maps to input c
            4'd3: out = d; // sel = 3 maps to input d
            4'd4: out = e; // sel = 4 maps to input e
            4'd5: out = f; // sel = 5 maps to input f
            4'd6: out = g; // sel = 6 maps to input g
            4'd7: out = h; // sel = 7 maps to input h
            4'd8: out = i; // sel = 8 maps to input i
            default: out = 16'b1111111111111111; // sel = 9 to 15 maps to all ones
        endcase
    end

endmodule