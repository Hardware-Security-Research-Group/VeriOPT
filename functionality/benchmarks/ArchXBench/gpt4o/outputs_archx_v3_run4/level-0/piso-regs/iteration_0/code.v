module piso_8bit(
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    input load,        // Load enable signal (active high)
    input [7:0] pin,   // Parallel input
    output reg sout    // Serial output
);

    // Register Declaration
    // step2: Declare an 8-bit register to hold the parallel input data for shifting.
    reg [7:0] shift_register;

    // Always Block for Synchronous Operations
    // step3: Create an always block that is triggered on the rising edge of the clock `clk`.
    always @(posedge clk) begin
        // Synchronous Reset Logic
        // step4: Check if the reset `rst` is active.
        if (rst) begin
            // If `rst` is high, clear the shift register by setting it to 0.
            shift_register <= 8'b0;
        end 
        // Load Logic
        // step5: If `rst` is not active and `load` is high, load the parallel input `pin` into the shift register.
        else if (load) begin
            shift_register <= pin;
        end 
        // Shift Logic
        // step6: If `rst` is not active and `load` is low, shift the register contents to the right on each clock cycle.
        else begin
            shift_register <= {1'b0, shift_register[7:1]}; // Shift right
        end
    end

    // Serial Output Assignment
    // step7: Assign the LSB of the shift register to the serial output `sout`.
    assign sout = shift_register[0];

endmodule