// Module Declaration: Declare the module multi_16bit with the specified input and output ports.
module multi_16bit (
    input clk, // Chip clock signal.
    input rst_n, // Active-low reset signal. Defined as 0 for chip reset and 1 for reset signal inactive.
    input start, // Chip enable signal to initiate the multiplication operation.
    input [15:0] ain, // Input signal representing the multiplicand (a) with a data width of 16 bits.
    input [15:0] bin, // Input signal representing the multiplier (b) with a data width of 16 bits.
    output [31:0] yout, // Product output signal with a data width of 32 bits.
    output done // Chip output flag signal. Defined as 1 indicates the completion of the multiplication operation.
);

// Register Declaration: Declare registers for the multiplicand (areg), multiplier (breg), and product (yout_r).
reg [15:0] areg; // Register to store the multiplicand.
reg [15:0] breg; // Register to store the multiplier.
reg [31:0] yout_r; // Register to store the product.
reg [4:0] i; // Register to store the shift count.
reg done_r; // Register to store the multiplication completion flag.

// Implementation Step 3: Shift Count Register - Update the shift count register (i) on every positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n).
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, indicating a reset condition, set the shift count register to 0.
    if (!rst_n) begin
        i <= 0;
        areg <= 0;
        breg <= 0;
        yout_r <= 0;
        done_r <= 0;
    end 
    // If the start signal is active (start) and the shift count register is less than 17, increment the shift count register by 1.
    else if (start) begin
        // When the shift count register is 0, store the multiplicand (ain) and multiplier (bin) in the respective registers.
        if (i == 0) begin
            areg <= ain;
            breg <= bin;
        end
        // Increment the shift count register.
        i <= i + 1;
        // If the shift count register is equal to 16, set the multiplication completion flag to 1 and reset the start signal.
        if (i == 16) begin
            done_r <= 1;
            // FIX: Reset the start signal to 0 after the multiplication operation is complete.
            start <= 0; 
        end 
        // If the shift count register is equal to 17, reset the multiplication completion flag to 0 and reset the shift count register.
        else if (i == 17) begin
            done_r <= 0;
            i <= 0;
        end
        // Perform the shift and accumulate operation.
        if (i > 0 && i < 17) begin
            // FIX: Perform the shift and accumulate operation correctly.
            if (breg[i-1] == 1) begin
                yout_r <= yout_r + (areg << (i - 1));
            end
        end
    end 
    // If the start signal is inactive, reset the shift count register to 0.
    else begin
        i <= 0;
        areg <= 0;
        breg <= 0;
        yout_r <= 0;
        done_r <= 0;
    end
end

// Implementation Step 6: Output Assignment - Assign the product output (yout) the value of the product register (yout_r).
assign yout = yout_r;
assign done = done_r;

endmodule