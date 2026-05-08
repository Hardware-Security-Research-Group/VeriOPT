module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 1: Initialize the output as a reg for combinational assignment
reg [2:0] out_reg;

// Step 2: Assign the register to the output wire
assign out = out_reg;

// Step 3: Combinational logic to determine the index of the highest active input
always @(*) begin
    // Default assignment for invalid or multiple active inputs
    out_reg = 3'b000;
    
    // Step 4: Logic to handle one-hot inputs and assign corresponding binary index
    case (in)
        8'b0000_0001: out_reg = 3'b000; // Input 0
        8'b0000_0010: out_reg = 3'b001; // Input 1
        8'b0000_0100: out_reg = 3'b010; // Input 2
        8'b0000_1000: out_reg = 3'b011; // Input 3
        8'b0001_0000: out_reg = 3'b100; // Input 4
        8'b0010_0000: out_reg = 3'b101; // Input 5
        8'b0100_0000: out_reg = 3'b110; // Input 6
        8'b1000_0000: out_reg = 3'b111; // Input 7
        default: out_reg = 3'b000; // Invalid or multiple inputs result in 0
    endcase
    
    // Step 5: Propagate X/Z if any input is X/Z
    if (^in === 1'bx || ^in === 1'bz) begin
        out_reg = 3'bxxx;
    end
end

endmodule