module TopModule (
    input clk,               // Clock signal
    input load,              // Load signal
    input [1:0] ena,         // Enable signal to determine rotation direction
    input [99:0] data,       // 100-bit data input
    output reg [99:0] q      // 100-bit output to hold the current state of the rotator
);

    // Register to store the current state of the rotator
    reg [99:0] shift_reg;

    // Always block for synchronous operations on the positive edge of the clock
    always @(posedge clk) begin
        // Step 4: Check if the load signal is high
        if (load) begin
            // Step 4a: Load shift_reg with data[99:0]
            shift_reg <= data;
        end else begin
            // Step 5: Rotation logic controlled by ena[1:0]
            case (ena)
                2'b01: begin
                    // Step 5a: Rotate right by one bit
                    shift_reg <= {shift_reg[0], shift_reg[99:1]};
                end
                2'b10: begin
                    // Step 5b: Rotate left by one bit
                    shift_reg <= {shift_reg[98:0], shift_reg[99]};
                end
                default: begin
                    // Step 5c: Do not perform any rotation for 2'b00 or 2'b11
                    shift_reg <= shift_reg;
                end
            endcase
        end
    end

    // Step 6: Output Assignment
    // Continuously assign the value of shift_reg to the output q
    assign q = shift_reg;

endmodule