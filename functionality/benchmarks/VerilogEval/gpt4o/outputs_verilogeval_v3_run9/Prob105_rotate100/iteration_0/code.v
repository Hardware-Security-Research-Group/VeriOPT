module TopModule (
    input clk,                  // Clock signal
    input load,                 // Synchronous load signal
    input [1:0] ena,            // 2-bit enable signal for rotation direction
    input [99:0] data,          // 100-bit input data
    output [99:0] q             // 100-bit output of the rotator
);

    // Step 2: Register Declaration
    // Declare a 100-bit register to store the current state of the rotator
    reg [99:0] shift_reg;

    // Step 3: Synchronous Process
    // Always block to handle synchronous operations on the positive edge of the clock
    always @(posedge clk) begin
        // Step 4: Load Operation
        // If load is high, load shift_reg with data input
        if (load) begin
            shift_reg <= data;
        end
        // Step 5: Rotation Logic
        else begin
            // Right Rotate (ena == 2'b01): Rotate shift_reg to the right by 1 bit
            if (ena == 2'b01) begin
                shift_reg <= {shift_reg[0], shift_reg[99:1]};
            end
            // Left Rotate (ena == 2'b10): Rotate shift_reg to the left by 1 bit
            else if (ena == 2'b10) begin
                shift_reg <= {shift_reg[98:0], shift_reg[99]};
            end
            // No Rotate (ena == 2'b00 or 2'b11): Maintain the current state of shift_reg
            else begin
                shift_reg <= shift_reg;
            end
        end
    end

    // Step 6: Output Assignment
    // Assign the contents of shift_reg to the output q
    assign q = shift_reg;

endmodule