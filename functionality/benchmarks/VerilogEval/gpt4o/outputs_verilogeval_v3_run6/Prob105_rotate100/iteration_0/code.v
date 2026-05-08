module TopModule (
    input wire clk,
    input wire load,
    input wire [1:0] ena,
    input wire [99:0] data,
    output reg [99:0] q
);

    // Internal register to hold the current state of the rotator
    reg [99:0] shift_reg;

    // Always block for synchronous operations
    always @(posedge clk) begin
        // Step 3a: Handle Synchronous Load
        if (load) begin
            // Load the shift_reg with the input data
            shift_reg <= data;
        end else begin
            // Step 3b: Handle Rotation Based on ena
            case (ena)
                2'b01: begin
                    // Rotate right by one bit
                    shift_reg <= {shift_reg[0], shift_reg[99:1]};
                end
                2'b10: begin
                    // Rotate left by one bit
                    shift_reg <= {shift_reg[98:0], shift_reg[99]};
                end
                // 2'b00 and 2'b11 do not rotate
                default: begin
                    shift_reg <= shift_reg;
                end
            endcase
        end
    end

    // Step 4: Connect the Register to the Output
    // Assign the value of shift_reg to the output q
    assign q = shift_reg;

endmodule