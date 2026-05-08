module TopModule (
    input clk,        // Clock signal
    input resetn,     // Active-low synchronous reset
    input in,         // Input to the shift register
    output out        // Output from the shift register
);

    // Step 2: Declare Internal Registers
    reg [3:0] shift_reg; // 4-bit register to hold the state of the shift register

    // Step 3: Implement Shift Register Logic
    always @(posedge clk) begin
        // Step 3.1: Synchronous reset logic
        if (!resetn) begin
            // Reset the shift register to all zeros
            shift_reg <= 4'b0000;
        end else begin
            // Step 4: Shift Operation
            // Shift left and load the input into the LSB
            shift_reg <= {shift_reg[2:0], in};
        end
    end

    // Step 5: Output Assignment
    assign out = shift_reg[3]; // Assign the MSB of the shift register to the output

endmodule