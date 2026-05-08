module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output reg sout     // Serial output
);

    // Step 2: Register Declaration
    // Register to hold the data for shifting
    reg [7:0] shift_reg;

    // Step 3: Synchronous Reset and Load Logic
    // Always block for synchronous operations
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset - Clear the shift register
            shift_reg <= 8'b0;
        end else if (load) begin
            // Step 4: Load parallel input into the shift register
            shift_reg <= pin;
        end else begin
            // Step 4: Shift the register content to the right
            shift_reg <= {1'b0, shift_reg[7:1]};
        end
    end

    // Step 5: Output Assignment
    // Assign the least significant bit of the shift register to sout
    assign sout = shift_reg[0];

endmodule