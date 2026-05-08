// Module Declaration: Step 1
module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Input Validation: Step 2
reg [7:0] one_hot_check;
always @(*) begin
    // Check if exactly one input bit is high
    one_hot_check = 8'b1;
    for (int i = 0; i < 8; i++) begin
        for (int j = i + 1; j < 8; j++) begin
            one_hot_check = one_hot_check & ~(in[i] & in[j]);
        end
    end
end

// Encoder Logic: Step 3
reg [2:0] encoder_out;
always @(*) begin
    // Initialize encoder output to 0
    encoder_out = 3'b0;
    
    // Check if input is one-hot
    if (one_hot_check) begin
        // Output binary representation of the index of the highest active input
        if (in[7]) encoder_out = 3'b111;
        else if (in[6]) encoder_out = 3'b110;
        else if (in[5]) encoder_out = 3'b101;
        else if (in[4]) encoder_out = 3'b100;
        else if (in[3]) encoder_out = 3'b011;
        else if (in[2]) encoder_out = 3'b010;
        else if (in[1]) encoder_out = 3'b001;
        else if (in[0]) encoder_out = 3'b000;
    end
    // Fix: Drive output to 0 if input is not one-hot
    else encoder_out = 3'b000;
end

// Output Assignment: Step 6
// Fix: Use continuous assignment to drive output port
assign out = encoder_out;

// Additional Fix: Handle X-propagation
// Since Verilog does not support X-propagation by default, we need to explicitly handle it
// We can do this by checking if any of the input bits are X
reg x_propagate;
always @(*) begin
    x_propagate = 1'b0;
    for (int i = 0; i < 8; i++) begin
        if (in[i] === 1'bx) x_propagate = 1'b1;
    end
end
// If any input bit is X, drive output to X
assign out = (x_propagate) ? 3'bx : encoder_out;

endmodule