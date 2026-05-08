module TopModule(
    input [7:0] in,  // Declare the input port 'in' with 8 bits
    output reg [2:0] pos  // Declare the output port 'pos' with 3 bits
);

    always @(*) begin
        // Fix: Initialize pos to zero to cover the default case where no bits are high
        pos = 3'd0;
        
        // Fix: Implement priority encoding by checking each bit from LSB to MSB
        if (in[0]) pos = 3'd0;  // Check if the least significant bit is high
        else if (in[1]) pos = 3'd1;  // Check the next bit
        else if (in[2]) pos = 3'd2;  // Continue checking subsequent bits
        else if (in[3]) pos = 3'd3;
        else if (in[4]) pos = 3'd4;
        else if (in[5]) pos = 3'd5;
        else if (in[6]) pos = 3'd6;
        else if (in[7]) pos = 3'd7;  // Check if the most significant bit is high
    end

endmodule