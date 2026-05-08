module TopModule(
    input [3:0] in,    // 4-bit input vector
    output reg [1:0] pos // 2-bit output representing position of first '1'
);

    // Combinational Logic for Priority Encoding using if-else statements
    always @(*) begin
        // Fix: Ensure logic checks each bit from highest to lowest priority
        if (in[3]) 
            pos = 2'b11; // Set pos to 3 if in[3] is high
        else if (in[2]) 
            pos = 2'b10; // Set pos to 2 if in[2] is high
        else if (in[1]) 
            pos = 2'b01; // Set pos to 1 if in[1] is high
        else if (in[0]) 
            pos = 2'b00; // Set pos to 0 if in[0] is high
        else 
            pos = 2'b00; // Default case: no bits are high
    end

endmodule