module TopModule(
    input [3:0] in,    // 4-bit input vector
    output reg [1:0] pos // 2-bit output representing position of first '1'
);

    // Combinational Logic for Priority Encoding
    always @(*) begin
        // Fix: Ensure logic checks each bit from highest to lowest priority
        if (in[3]) 
            pos = 2'b11; // If in[3] is high, set pos to 3
        else if (in[2]) 
            pos = 2'b10; // If in[2] is high, set pos to 2
        else if (in[1]) 
            pos = 2'b01; // If in[1] is high, set pos to 1
        else if (in[0]) 
            pos = 2'b00; // If in[0] is high, set pos to 0
        else 
            pos = 2'b00; // Default case: no high bits, set pos to 0
    end

endmodule