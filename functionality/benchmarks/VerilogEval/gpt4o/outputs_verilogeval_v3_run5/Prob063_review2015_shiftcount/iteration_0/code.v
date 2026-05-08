module TopModule(
    input clk,            // Clock signal
    input shift_ena,      // Shift enable signal
    input count_ena,      // Count enable signal
    input data,           // Input data to be shifted
    output reg [3:0] q    // 4-bit output representing the shift register
);

    reg [3:0] shift_reg;  // Internal 4-bit register for holding shift/counter value

    // Step 2: Shift Register Logic
    always @(posedge clk) begin
        if (shift_ena) begin
            // Step 2c & 2d: Shift data into the MSB and shift others to the right
            shift_reg <= {data, shift_reg[3:1]};
        end
        else if (count_ena) begin
            // Step 3b: Decrement the shift register value
            shift_reg <= shift_reg - 1;
        end
    end

    // Step 4a: Output Assignment
    assign q = shift_reg;  // Assign the value of the shift register to output q

endmodule