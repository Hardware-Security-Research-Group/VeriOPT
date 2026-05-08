module TopModule (
    input [3:0] in,   // Step 1: Declare 4-bit input port
    output reg [1:0] pos // Step 1: Declare 2-bit output port for position
);

// Step 2: Implement combinational logic for priority encoding
always @(*) begin
    // Step 3: Check each bit starting from the MSB
    if (in[3] == 1'b1) begin
        pos = 2'b11; // If in[3] is '1', output position is 3
    end
    else if (in[2] == 1'b1) begin
        pos = 2'b10; // If in[2] is '1', output position is 2
    end
    else if (in[1] == 1'b1) begin
        pos = 2'b01; // If in[1] is '1', output position is 1
    end
    else if (in[0] == 1'b1) begin
        pos = 2'b00; // If in[0] is '1', output position is 0
    end
    else begin
        pos = 2'b00; // Step 4: If all inputs are '0', output position is 0
    end
end

endmodule