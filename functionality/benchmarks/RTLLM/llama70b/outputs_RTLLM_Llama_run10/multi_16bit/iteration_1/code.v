// Module: multi_16bit
// Description: Unsigned 16-bit multiplier using shift and accumulate operations

module multi_16bit(
    // Input ports
    input clk, 
    input rst_n,
    input start,
    input [15:0] ain, 
    input [15:0] bin, 
    // Output ports
    output [31:0] yout,
    output done
);

// Step 1: Declare internal registers and wires
reg [4:0] i; // Shift count register
reg [15:0] areg; // Multiplicand register
reg [15:0] breg; // Multiplier register
reg [31:0] yout_r; // Product register
reg done_r; // Multiplication completion flag register

// Step 2: Implement data bit control
always @(posedge clk or negedge rst_n) begin
    // If the reset signal is low, set the shift count register to 0
    if (!rst_n) begin
        i <= 5'd0; // Step 3: Reset shift count register
    end
    else if (start && i < 5'd16) begin
        // If the start signal is active and the shift count register is less than 17, increment the shift count register
        i <= i + 1'b1; // Step 4: Increment shift count register
    end
    else if (!start) begin
        // If the start signal is inactive, reset the shift count register to 0
        i <= 5'd0; // Step 5: Reset shift count register
    end
end

// Step 6: Implement multiplication completion flag generation
always @(posedge clk or negedge rst_n) begin
    // If the reset signal is low, set the multiplication completion flag to 0
    if (!rst_n) begin
        done_r <= 1'b0; // Step 7: Reset multiplication completion flag
    end
    else if (i == 5'd16) begin
        // If the shift count register is equal to 16, set the multiplication completion flag to 1
        done_r <= 1'b1; // Step 8: Set multiplication completion flag
    end
    else if (i == 5'd17) begin
        // If the shift count register is equal to 17, reset the multiplication completion flag to 0
        done_r <= 1'b0; // Step 9: Reset multiplication completion flag
    end
end

// Step 10: Implement shift and accumulate operation
always @(posedge clk or negedge rst_n) begin
    // If the reset signal is low, reset the multiplicand register, multiplier register, and product register to 0
    if (!rst_n) begin
        areg <= 16'd0; // Step 11: Reset multiplicand register
        breg <= 16'd0; // Step 12: Reset multiplier register
        yout_r <= 32'd0; // Step 13: Reset product register
    end
    else if (start) begin
        // If the start signal is active, start the multiplication operation
        if (i == 5'd0) begin
            // When the shift count register is 0, store the multiplicand and multiplier in the respective registers
            areg <= ain; // Step 14: Store multiplicand
            breg <= bin; // Step 15: Store multiplier
            yout_r <= 32'd0; // Step 16: Initialize product register
        end
        else if (i > 5'd0 && i < 5'd17) begin
            // For shift counts greater than 0 and less than 17, accumulate the shifted value of the multiplier register
            reg [15:0] temp_areg; // Temporary register to store the current value of areg
            temp_areg = areg; // Store the current value of areg in temp_areg
            for (int j = 0; j < 16; j++) begin
                // Check all the bits of the multiplicand register areg
                if (temp_areg[j] == 1'b1) begin
                    // If the bit at position j in the multiplicand register areg is high, accumulate the shifted value of the multiplier register
                    yout_r <= yout_r + (breg << j); // Step 17: Accumulate shifted value
                end
            end
            // Shift the multiplier register to the right by 1 bit
            breg <= breg >> 1; // Step 18: Shift multiplier register
        end
    end
    else begin
        // If the start signal is inactive, reset the multiplicand register, multiplier register, and product register to 0
        areg <= 16'd0; // Step 19: Reset multiplicand register
        breg <= 16'd0; // Step 20: Reset multiplier register
        yout_r <= 32'd0; // Step 21: Reset product register
    end
end

// Step 17: Implement output assignment
assign yout = yout_r; // Assign product output
assign done = done_r; // Assign multiplication completion flag

endmodule