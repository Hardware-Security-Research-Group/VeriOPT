module TopModule(
    input [3:0] in,    // 4-bit input vector
    output reg [1:0] pos // 2-bit output representing position of first '1'
);

    // Combinational Logic for Priority Encoding using if-else statements
    always @(*) begin
        // Re-evaluate logic to ensure correct handling of all inputs
        if (in[3]) 
            pos = 2'b11; // Highest priority for in[3]
        else if (in[2]) 
            pos = 2'b10; // Next priority for in[2]
        else if (in[1]) 
            pos = 2'b01; // Next priority for in[1]
        else if (in[0]) 
            pos = 2'b00; // Lowest priority for in[0]
        else 
            pos = 2'b00; // Default case: no bits are high
    end

endmodule