module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output reg [99:0] q
);

// Register Initialization
reg [99:0] shift_reg;

// Always Block for Synchronous Operations
always @(posedge clk) begin
    // Load Operation
    if (load) begin
        // Fix: Ensure synchronous loading of data into shift_reg
        shift_reg <= data;
    end else begin
        // Rotate Operation
        case (ena)
            2'b01: begin
                // Fix: Rotate Right by one bit, wrap LSB to MSB
                shift_reg <= {shift_reg[0], shift_reg[99:1]};
            end
            2'b10: begin
                // Fix: Rotate Left by one bit, wrap MSB to LSB
                shift_reg <= {shift_reg[98:0], shift_reg[99]};
            end
            default: begin
                // No Operation, retain current state
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Output Assignment
always @(*) begin
    // Assign the current state of shift_reg to output q
    q = shift_reg;
end

endmodule