module TopModule (
    input        sel,     // Select input for choosing between a and b
    input  [7:0] a,       // 8-bit input a
    input  [7:0] b,       // 8-bit input b
    output reg [7:0] out  // Fix: Changed to reg for procedural assignment
);

    // Fix: Use an always block for procedural assignment
    // This ensures synchronization with changes in sel, a, or b
    always @(*) begin
        out = (sel) ? b : a; // Ensure entire vector is considered
    end

endmodule