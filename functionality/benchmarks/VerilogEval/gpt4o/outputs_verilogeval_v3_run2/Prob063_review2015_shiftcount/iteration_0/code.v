module TopModule (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q
);

    // Register to hold the current value of the shift register
    reg [3:0] shift_reg;

    // Initial block for simulation; in hardware, initial values might be set by reset logic
    initial begin
        shift_reg = 4'b0000; // Initialize the shift register to 0
    end

    // Step 3: Sequential Logic for Shift Register and Counter
    always @(posedge clk) begin
        // Substep 3a: Shift Operation
        if (shift_ena) begin
            shift_reg <= {shift_reg[2:0], data}; // Shift left and input data into MSB
        end
        // Substep 3b: Count Operation
        else if (count_ena) begin
            shift_reg <= shift_reg - 1; // Decrement the shift register value
        end
    end

    // Step 4: Output Assignment
    assign q = shift_reg; // Assign the value of shift_reg to output q

endmodule