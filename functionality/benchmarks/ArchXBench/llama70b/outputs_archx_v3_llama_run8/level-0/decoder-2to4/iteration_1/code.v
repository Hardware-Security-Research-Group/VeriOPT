// Define the Module and Ports
module decoder_2to4 (
    input  [1:0] in,
    input        enable,
    output [3:0] out
);

// Define internal wires and registers
reg [3:0] out_reg;

// Implement the logic for the decoder
// Fix: Handle the case where enable is 0
always @(*) begin
    // If enable is 0, set the output to all zeros
    if (~enable) begin
        // Fix: Set out_reg to 4'b0000 when enable is 0
        out_reg = 4'b0000;
    end else begin
        // Use a case statement to set the output based on the value of in
        case (in)
            2'b00: out_reg = 4'b0001; // out[0] = ~in[1] & ~in[0] & enable
            2'b01: out_reg = 4'b0010; // out[1] = ~in[1] & in[0] & enable
            2'b10: out_reg = 4'b0100; // out[2] = in[1] & ~in[0] & enable
            2'b11: out_reg = 4'b1000; // out[3] = in[1] & in[0] & enable
        endcase
    end
end

// Assign the output
assign out = out_reg;

endmodule