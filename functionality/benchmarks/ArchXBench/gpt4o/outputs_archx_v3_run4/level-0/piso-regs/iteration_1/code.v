module piso_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input load,        // Load enable signal (active high)
    input [7:0] pin,   // Parallel input
    output reg sout    // Serial output
);

    // Register Declaration
    reg [7:0] shift_register;

    // Always Block for Synchronous Operations
    always @(posedge clk) begin
        // Synchronous Reset Logic
        if (rst) begin
            shift_register <= 8'b0;
        end 
        // Load Logic
        else if (load) begin
            shift_register <= pin;
        end 
        // Shift Logic (Corrected for MSB-first order)
        // Fix: Shift the register contents to the left to shift out MSB first
        else begin
            shift_register <= {shift_register[6:0], 1'b0}; // Shift left
        end
    end

    // Serial Output Assignment (Corrected for MSB-first order)
    // Fix: Assign the MSB of the shift register to sout
    assign sout = shift_register[7];

endmodule