module TopModule (
    input        sel,     // Select input for choosing between a and b
    input  [7:0] a,       // 8-bit input a
    input  [7:0] b,       // 8-bit input b
    output reg [7:0] out  // Ensure reg type for procedural assignment
);

    // Re-evaluate and ensure correct logic for 2-to-1 multiplexer
    always @(*) begin
        out = sel ? b : a; // Selects b if sel is 1, otherwise a
    end

endmodule