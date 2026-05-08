module TopModule(
    input [7:0] in,
    output [2:0] pos
);
    // step1: Declare the module TopModule with the specified interface.
    // The module should have an 8-bit input port named 'in'.
    // The module should have a 3-bit output port named 'pos'.

    // step2: Initialize the output pos to 0.
    // This will be the default value when no bits are high in the input vector.
    reg [2:0] pos_reg;
    initial pos_reg = 3'd0;

    // step3: Check each bit in the input vector from least significant to most significant.
    // If a bit is found to be 1, the corresponding position should be assigned to the output pos.
    // The position can be calculated using the bit index (0-7) and converting it to a 3-bit binary value.
    always @(*) begin
        // step4: Use a case statement or if-else statements to check each bit in the input vector and update the output pos accordingly.
        // For example, if bit[0] is 1, pos should be 3'd0.
        // If bit[1] is 1 and bit[0] is 0, pos should be 3'd1, and so on.
        pos_reg = 3'd0; // default value
        if (in[0]) pos_reg = 3'd0;
        else if (in[1]) pos_reg = 3'd1;
        else if (in[2]) pos_reg = 3'd2;
        else if (in[3]) pos_reg = 3'd3;
        else if (in[4]) pos_reg = 3'd4;
        else if (in[5]) pos_reg = 3'd5;
        else if (in[6]) pos_reg = 3'd6;
        else if (in[7]) pos_reg = 3'd7;
        // step5: Use a priority encoder logic to ensure that the first bit that is 1 is reported.
        // This can be achieved by checking the bits from least significant to most significant and updating the output pos as soon as a bit is found to be 1.
    end

    // assign the output
    assign pos = pos_reg;
endmodule