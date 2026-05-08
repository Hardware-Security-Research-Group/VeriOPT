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
            // Step 5: Shift Operation
            // Shift the register right by one bit
            shift_reg <= {1'b0, shift_reg[7:1]};
        end
    end

    // Step 6: Assign Serial Output
    assign sout = shift_reg[0]; // The least significant bit (LSB) of shift_reg is assigned to sout

endmodule