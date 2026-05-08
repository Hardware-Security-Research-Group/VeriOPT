module TopModule (
    input  [15:0] a,
    input  [15:0] b,
    input  [15:0] c,
    input  [15:0] d,
    input  [15:0] e,
    input  [15:0] f,
    input  [15:0] g,
    input  [15:0] h,
    input  [15:0] i,
    input  [3:0]  sel,
    output reg [15:0] out
);

    // Step 2: Multiplexer Logic
    always @(*) begin
        // Step 2a: Use a case statement to implement the multiplexer logic
        case (sel)
            // Step 2b: Cover each selection case
            4'd0: out = a;  // When sel is 0, assign out to a
            4'd1: out = b;  // When sel is 1, assign out to b
            4'd2: out = c;  // When sel is 2, assign out to c
            4'd3: out = d;  // When sel is 3, assign out to d
            4'd4: out = e;  // When sel is 4, assign out to e
            4'd5: out = f;  // When sel is 5, assign out to f
            4'd6: out = g;  // When sel is 6, assign out to g
            4'd7: out = h;  // When sel is 7, assign out to h
            4'd8: out = i;  // When sel is 8, assign out to i

            // Step 2c: For unused cases, set out to all 1s
            default: out = 16'b1111111111111111;
        endcase
    end

    // Step 4: End Module
endmodule