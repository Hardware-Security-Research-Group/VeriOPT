module TopModule (
    input [15:0] a, // 16-bit input
    input [15:0] b, // 16-bit input
    input [15:0] c, // 16-bit input
    input [15:0] d, // 16-bit input
    input [15:0] e, // 16-bit input
    input [15:0] f, // 16-bit input
    input [15:0] g, // 16-bit input
    input [15:0] h, // 16-bit input
    input [15:0] i, // 16-bit input
    input [3:0] sel, // 4-bit selector input
    output reg [15:0] out // 16-bit output
);

    // Step 2 & 3: Implementing the combinational logic for the multiplexer
    always @(*) begin
        case (sel)
            4'd0: out = a; // Case 0: Select input a
            4'd1: out = b; // Case 1: Select input b
            4'd2: out = c; // Case 2: Select input c
            4'd3: out = d; // Case 3: Select input d
            4'd4: out = e; // Case 4: Select input e
            4'd5: out = f; // Case 5: Select input f
            4'd6: out = g; // Case 6: Select input g
            4'd7: out = h; // Case 7: Select input h
            4'd8: out = i; // Case 8: Select input i
            default: out = 16'hFFFF; // Default case for sel = 9 to 15
        endcase
    end

endmodule