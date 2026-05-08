module TopModule (
    input [3:0] in,   // Declare 4-bit input port
    output reg [1:0] pos // Declare 2-bit output port for position
);

// Implement combinational logic for priority encoding
always @(*) begin
    // Fix: Initialize pos to 0 as a default condition to handle case when no inputs are '1'
    pos = 2'b00;
    
    // Fix: Check each bit starting from the MSB to ensure correct priority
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
    // No additional else required as pos is initialized to 0 for all '0' input case
end

endmodule