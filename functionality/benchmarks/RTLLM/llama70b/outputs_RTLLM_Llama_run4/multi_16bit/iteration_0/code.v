module multi_16bit(
    input clk, 
    input rst_n,
    input start,
    input [15:0] ain, 
    input [15:0] bin, 
    output reg [31:0] yout,
    output reg done
);

// Step 2: Define the internal registers and signals
reg [4:0] i; // shift count register
reg [15:0] areg; // multiplicand register
reg [15:0] breg; // multiplier register
reg [31:0] yout_r; // product register
reg done_r; // multiplication completion flag

// Step 3: Implement the shift count register update logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: If the reset signal (rst_n) is low, set the shift count register (i) to 0.
    if (!rst_n) begin
        i <= 5'd0;
    end
    // Step 3: If the start signal (start) is active and the shift count register (i) is less than 17, increment the shift count register (i) by 1.
    else if (start && (i < 5'd16)) begin
        i <= i + 1'd1;
    end
    // Step 3: If the start signal (start) is inactive, reset the shift count register (i) to 0.
    else if (!start) begin
        i <= 5'd0;
    end
end

// Step 4: Implement the multiplication completion flag generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: If the reset signal (rst_n) is low, set the multiplication completion flag (done_r) to 0.
    if (!rst_n) begin
        done_r <= 1'd0;
    end
    // Step 4: If the shift count register (i) is equal to 16, set the multiplication completion flag (done_r) to 1.
    else if (i == 5'd16) begin
        done_r <= 1'd1;
    end
    // Step 4: If the shift count register (i) is equal to 17, reset the multiplication completion flag (done_r) to 0.
    else if (i == 5'd17) begin
        done_r <= 1'd0;
    end
end

// Step 5: Implement the shift and accumulate operation
always @(posedge clk or negedge rst_n) begin
    // Step 5: If the reset signal (rst_n) is low, reset the multiplicand register (areg), multiplier register (breg), and product register (yout_r) to 0.
    if (!rst_n) begin
        areg <= 16'd0;
        breg <= 16'd0;
        yout_r <= 32'd0;
    end
    // Step 5: If the start signal (start) is active, start the multiplication operation.
    else if (start) begin
        // Step 5: When the shift count register (i) is 0, store the multiplicand (ain) and multiplier (bin) in the respective registers (areg and breg).
        if (i == 5'd0) begin
            areg <= ain;
            breg <= bin;
        end
        // Step 5: For shift counts greater than 0 and less than 17, if the bit at position i-1 in the multiplicand register (areg) is high, accumulate the shifted value of the multiplier register (breg) by shifting it left by i-1 positions and appending zeros at the least significant bit positions.
        else if (i > 5'd0 && i < 5'd17) begin
            if (areg[15 - i + 1] == 1'd1) begin
                yout_r <= yout_r + (breg << (i - 1));
            end
        end
    end
end

// Step 6: Assign the product output
always @(posedge clk or negedge rst_n) begin
    // Step 6: Assign the product output (yout) the value of the product register (yout_r).
    if (!rst_n) begin
        yout <= 32'd0;
    end
    else begin
        yout <= yout_r;
    end
end

// Step 7: Instantiate the multiplication completion flag output
always @(posedge clk or negedge rst_n) begin
    // Step 7: Assign the multiplication completion flag output (done) the value of the multiplication completion flag register (done_r).
    if (!rst_n) begin
        done <= 1'd0;
    end
    else begin
        done <= done_r;
    end
end

endmodule