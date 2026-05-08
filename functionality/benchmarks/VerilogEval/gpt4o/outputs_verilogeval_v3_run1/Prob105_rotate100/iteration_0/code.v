module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output reg [99:0] q
);

// Step 2: Register Initialization
reg [99:0] shift_reg;

// Step 3: Synchronous Logic for Load and Rotate
always @(posedge clk) begin
    // Sub-step 3a: Check if load is high
    if (load) begin
        // Load shift_reg with data[99:0]
        shift_reg <= data;
    end else begin
        // Sub-step 3b: Check ena[1:0] to determine rotation direction
        case (ena)
            2'b01: begin
                // Sub-step 3b(i): Rotate right by one bit
                shift_reg <= {shift_reg[0], shift_reg[99:1]};
            end
            2'b10: begin
                // Sub-step 3b(ii): Rotate left by one bit
                shift_reg <= {shift_reg[98:0], shift_reg[99]};
            end
            default: begin
                // Sub-step 3b(iii): Do not change shift_reg
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Step 4: Output Assignment
assign q = shift_reg;

endmodule