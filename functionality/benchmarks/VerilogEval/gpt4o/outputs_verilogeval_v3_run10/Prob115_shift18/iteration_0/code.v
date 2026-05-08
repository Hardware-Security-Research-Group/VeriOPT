module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

    // Step 2: Register Declaration
    reg [63:0] shift_reg;

    // Step 3: Synchronous Logic
    always @(posedge clk) begin
        // Step 4: Load Operation
        if (load) begin
            // Load data into the shift register when load is high
            shift_reg <= data;
        end
        // Step 5: Shift Operation
        else if (ena) begin
            case (amount)
                2'b00: begin
                    // Shift Left by 1 Bit
                    shift_reg <= shift_reg << 1;
                end
                2'b01: begin
                    // Shift Left by 8 Bits
                    shift_reg <= shift_reg << 8;
                end
                2'b10: begin
                    // Arithmetic Shift Right by 1 Bit
                    shift_reg <= $signed(shift_reg) >>> 1;
                end
                2'b11: begin
                    // Arithmetic Shift Right by 8 Bits
                    shift_reg <= $signed(shift_reg) >>> 8;
                end
            endcase
        end
    end

    // Step 6: Output Assignment
    // Assign the contents of the shift register to the output q
    assign q = shift_reg;

endmodule