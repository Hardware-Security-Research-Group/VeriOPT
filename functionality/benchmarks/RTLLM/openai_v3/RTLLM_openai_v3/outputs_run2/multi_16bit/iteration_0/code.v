module multi_16bit (
    input clk,
    input rst_n,
    input start,
    input [15:0] ain,
    input [15:0] bin,
    output reg [31:0] yout,
    output reg done
);

// Registers for internal operations
reg [15:0] areg;  // Holds the multiplicand
reg [15:0] breg;  // Holds the multiplier
reg [31:0] yout_r;  // Accumulates the product
reg [4:0] i;  // Shift count register (0-16)
reg done_r;  // Completion flag

// Step 1: Data Bit Control
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition: Initialize shift count to 0
        i <= 5'd0;
    end else if (start && i < 5'd17) begin
        // If start is active and shift count is less than 17, increment shift count
        i <= i + 5'd1;
    end else if (!start) begin
        // If start is inactive, reset shift count
        i <= 5'd0;
    end
end

// Step 2: Multiplication Completion Flag Generation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition: Initialize done flag to 0
        done_r <= 1'b0;
    end else if (i == 5'd16) begin
        // If shift count reaches 16, set done flag
        done_r <= 1'b1;
    end else if (i == 5'd17) begin
        // If shift count is 17, reset done flag
        done_r <= 1'b0;
    end
end

// Step 3: Shift and Accumulate Operation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition: Initialize registers to 0
        areg <= 16'd0;
        breg <= 16'd0;
        yout_r <= 32'd0;
    end else if (start) begin
        // Start the multiplication operation
        if (i == 5'd0) begin
            // Load multiplicand and multiplier into registers
            areg <= ain;
            breg <= bin;
        end else if (i > 5'd0 && i < 5'd17) begin
            // Perform shift and accumulate operation
            if (areg[i-1]) begin
                yout_r <= yout_r + (breg << (i-1));
            end
        end
    end
end

// Step 4: Output Assignment
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition: Initialize outputs to 0
        yout <= 32'd0;
        done <= 1'b0;
    end else begin
        // Assign product and done flag to outputs
        yout <= yout_r;
        done <= done_r;
    end
end

endmodule