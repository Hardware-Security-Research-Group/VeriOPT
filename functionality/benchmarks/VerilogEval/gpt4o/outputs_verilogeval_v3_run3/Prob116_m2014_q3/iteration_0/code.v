module TopModule (
    input [3:0] x,       // 4-bit input x
    output reg f         // 1-bit output f
);

    // Step 2: Karnaugh Map Analysis
    // The simplified Boolean expression derived from the given Karnaugh map:
    // f = (x[3] & ~x[4] & x[1]) | (x[3] & x[4] & x[2]) | (~x[3] & x[4] & ~x[2])

    // Step 3: Implementing the Logic
    always @(*) begin
        f = (x[3] & ~x[4] & x[1]) | (x[3] & x[4] & x[2]) | (~x[3] & x[4] & ~x[2]);
    end

endmodule