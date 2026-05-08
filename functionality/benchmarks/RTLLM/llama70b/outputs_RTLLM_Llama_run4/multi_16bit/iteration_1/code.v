module multi_16bit(
    input clk, 
    input rst_n,
    input start,
    input [15:0] ain, 
    input [15:0] bin, 
    output reg [31:0] yout,
    output reg done
);

// Declare the internal registers and signals
reg [4:0] i; // shift count register
reg [15:0] areg; // multiplicand register
reg [15:0] breg; // multiplier register
reg [31:0] yout_r; // product register
reg done_r; // multiplication completion flag

// Implement the shift count register update logic
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, reset the internal registers
    if (!rst_n) begin
        // Reset the shift count register (i) to 0
        i <= 5'd0;
        // Reset the multiplicand register (areg) to 0
        areg <= 16'd0;
        // Reset the multiplier register (breg) to 0
        breg <= 16'd0;
        // Reset the product register (yout_r) to 0
        yout_r <= 32'd0;
        // Reset the multiplication completion flag (done_r) to 0
        done_r <= 1'd0;
    end
    // If the start signal is active, start the multiplication operation
    else if (start) begin
        // If the shift count register (i) is 0, store the multiplicand (ain) and multiplier (bin) in the respective registers
        if (i == 5'd0) begin
            // Store the multiplicand (ain) in the multiplicand register (areg)
            areg <= ain;
            // Store the multiplier (bin) in the multiplier register (breg)
            breg <= bin;
            // Reset the product register (yout_r) to 0
            yout_r <= 32'd0;
        end
        // If the shift count register (i) is greater than 0 and less than 16, perform the multiplication operation
        else if (i < 5'd16) begin
            // If the bit at position i in the multiplicand register (areg) is high, accumulate the shifted value of the multiplier register (breg) by shifting it left by i positions
            if (areg[15 - i] == 1'd1) begin
                // Accumulate the shifted value of the multiplier register (breg) by shifting it left by i positions
                yout_r <= yout_r + ({16'd0, breg} << i);
            end
            // Increment the shift count register (i) by 1
            i <= i + 1'd1;
        end
        // If the shift count register (i) is equal to 16, set the multiplication completion flag (done_r) to 1
        else begin
            // Set the multiplication completion flag (done_r) to 1
            done_r <= 1'd1;
        end
    end
    // If the start signal is inactive, reset the internal registers
    else begin
        // Reset the shift count register (i) to 0
        i <= 5'd0;
        // Reset the multiplicand register (areg) to 0
        areg <= 16'd0;
        // Reset the multiplier register (breg) to 0
        breg <= 16'd0;
        // Reset the product register (yout_r) to 0
        yout_r <= 32'd0;
        // Reset the multiplication completion flag (done_r) to 0
        done_r <= 1'd0;
    end
end

// Assign the product output (yout) the value of the product register (yout_r)
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, reset the product output (yout) to 0
    if (!rst_n) begin
        yout <= 32'd0;
        done <= 1'd0;
    end
    // Otherwise, assign the product output (yout) the value of the product register (yout_r)
    else begin
        yout <= yout_r;
        done <= done_r;
    end
end

endmodule