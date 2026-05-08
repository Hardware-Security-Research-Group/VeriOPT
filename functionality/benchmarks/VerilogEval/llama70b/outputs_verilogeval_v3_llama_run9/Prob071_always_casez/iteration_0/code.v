module TopModule(
    input  [7:0] in,  // input port in (8 bits)
    output [2:0] pos  // output port pos (3 bits)
);

// Step 1: Declare the module TopModule with input and output ports
// (already done above)

// Step 2: Initialize the output pos to 0
// Assuming no bits are high in the input vector
reg [2:0] pos_reg;  // internal register for pos
always @(in) begin
    // Step 3: Check each bit of the input vector from least significant to most significant
    // If a bit is high (1), update the output pos to the corresponding bit position (0 to 7)
    if (in[0] == 1'b1) begin  // check bit[0]
        pos_reg = 3'd0;  // update pos to 0
    end else if (in[1] == 1'b1) begin  // check bit[1]
        pos_reg = 3'd1;  // update pos to 1
    end else if (in[2] == 1'b1) begin  // check bit[2]
        pos_reg = 3'd2;  // update pos to 2
    end else if (in[3] == 1'b1) begin  // check bit[3]
        pos_reg = 3'd3;  // update pos to 3
    end else if (in[4] == 1'b1) begin  // check bit[4]
        pos_reg = 3'd4;  // update pos to 4
    end else if (in[5] == 1'b1) begin  // check bit[5]
        pos_reg = 3'd5;  // update pos to 5
    end else if (in[6] == 1'b1) begin  // check bit[6]
        pos_reg = 3'd6;  // update pos to 6
    end else if (in[7] == 1'b1) begin  // check bit[7]
        pos_reg = 3'd7;  // update pos to 7
    end else begin
        // Step 4: Handle the case where no bits are high in the input vector
        // Keep the output pos at 0
        pos_reg = 3'd0;  // keep pos at 0
    end
end

// Step 5: Assign the output pos based on the priority encoding
assign pos = pos_reg;  // assign pos_reg to output pos

endmodule