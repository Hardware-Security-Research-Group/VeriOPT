module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output sout         // Serial output
);

    // Step 2: Register Declaration
    reg [7:0] shift_reg; // Register to hold the parallel data and perform the shift operation

    // Step 3: Synchronous Reset and Step 4: Load Parallel Data
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset logic
            // If reset is active, clear the shift register
            shift_reg <= 8'b0;
        end else if (load) begin
            // Load parallel data into the shift register
            shift_reg <= pin;
        end else begin
            // Step 5: Shift Operation - Fix Applied
            // Shift the register left by one bit to make MSB shift out first
            shift_reg <= {shift_reg[6:0], 1'b0}; // Shifts left, MSB first
        end
    end

    // Step 6: Assign Serial Output - Fix Applied
    // Assign the most significant bit (MSB) of shift_reg to sout
    assign sout = shift_reg[7];

endmodule