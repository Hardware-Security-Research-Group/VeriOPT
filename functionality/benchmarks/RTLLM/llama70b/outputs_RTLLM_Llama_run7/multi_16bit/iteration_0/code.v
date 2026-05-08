// Step 1: Module Declaration
// Declare the module multi_16bit with the specified input and output ports
module multi_16bit(
    input clk,
    input rst_n,
    input start,
    input [15:0] ain,
    input [15:0] bin,
    output reg [31:0] yout,
    output reg done
);

// Step 2: Register and Signal Declarations
// Declare registers for storing the multiplicand, multiplier, and product
reg [15:0] areg;
reg [15:0] breg;
reg [31:0] yout_r;
// Declare a register for the shift count
reg [4:0] i;
// Declare a signal for the multiplication completion flag
reg done_r;

// Step 3: Update Shift Count Register
// On every positive edge of clk or the falling edge of rst_n, update the shift count register (i)
// If rst_n is low, reset i to 0
// If start is active and i is less than 17, increment i by 1
// If start is inactive, reset i to 0
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Reset condition
    if (~rst_n) begin
        i <= 0;
    end 
    // Step 3b: Increment shift count if start is active
    else if (start && (i < 17)) begin
        i <= i + 1;
    end 
    // Step 3c: Reset shift count if start is inactive
    else if (~start) begin
        i <= 0;
    end
end

// Step 4: Generate Multiplication Completion Flag
// On every positive edge of clk or the falling edge of rst_n, update the multiplication completion flag (done_r)
// If rst_n is low, set done_r to 0
// If i is equal to 16, set done_r to 1
// If i is equal to 17, reset done_r to 0
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Reset condition
    if (~rst_n) begin
        done_r <= 0;
    end 
    // Step 4b: Set done_r to 1 when multiplication is complete
    else if (i == 16) begin
        done_r <= 1;
    end 
    // Step 4c: Reset done_r to 0 after multiplication completion
    else if (i == 17) begin
        done_r <= 0;
    end
end

// Step 5: Perform Shift and Accumulate Operation
// On every positive edge of clk or the falling edge of rst_n, perform the shift and accumulate operation
// If rst_n is low, reset areg, breg, and yout_r to 0
// If start is active, start the multiplication operation
// When i is 0, store ain and bin in areg and breg, respectively
// For i greater than 0 and less than 17, if the bit at position i-1 in areg is high, accumulate the shifted value of breg by shifting it left by i-1 positions and appending zeros at the least significant bit positions into yout_r
always @(posedge clk or negedge rst_n) begin
    // Step 5a: Reset condition
    if (~rst_n) begin
        areg <= 0;
        breg <= 0;
        yout_r <= 0;
    end 
    // Step 5b: Initialize registers when start is active and i is 0
    else if (start && (i == 0)) begin
        areg <= ain;
        breg <= bin;
        yout_r <= 0;
    end 
    // Step 5c: Perform shift and accumulate operation
    else if (start && (i > 0) && (i < 17)) begin
        // Step 5d: Check if the bit at position i-1 in areg is high
        if (areg[i-1] == 1) begin
            yout_r <= yout_r + (breg << (i-1));
        end
    end
end

// Step 6: Output Assignment
// Assign the product output (yout) the value of the product register (yout_r)
// Assign the done signal the value of the multiplication completion flag (done_r)
always @(*) begin
    yout = yout_r;
    done = done_r;
end

endmodule