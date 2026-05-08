module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output reg [99:0] q
);

// Step 2: Register Initialization
reg [99:0] shift_reg;
// Fix: Changed temp_reg from wire to reg to allow procedural assignments.
reg [99:0] temp_reg;

// Step 3: Always Block for Synchronous Operations
always @(posedge clk) begin
    // Step 4: Load Operation
    if (load) begin
        // Load data into shift_reg
        shift_reg <= data;
    end else begin
        // Step 5: Rotate Operation
        case (ena)
            2'b01: begin
                // Rotate Right by one bit
                temp_reg[99:1] = shift_reg[98:0];
                temp_reg[0] = shift_reg[99];
            end
            2'b10: begin
                // Rotate Left by one bit
                temp_reg[98:0] = shift_reg[99:1];
                temp_reg[99] = shift_reg[0];
            end
            default: begin
                // No Operation
                temp_reg = shift_reg;
            end
        endcase
        // Step 6: Update Shift Register
        shift_reg <= temp_reg;
    end
end

// Step 7: Output Assignment
always @(*) begin
    q = shift_reg;
end

endmodule