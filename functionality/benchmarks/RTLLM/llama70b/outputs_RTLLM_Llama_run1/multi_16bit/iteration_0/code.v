module multi_16bit (
    input clk,
    input rst_n,
    input start,
    input [15:0] ain,
    input [15:0] bin,
    output [31:0] yout,
    output done
);

// Step 1: Module Declaration
// The module name is multi_16bit with the specified input and output ports.

// Step 2: Register Declaration
reg [4:0] i; // 5-bit register to store the shift count.
reg [15:0] areg; // 16-bit register to store the multiplicand.
reg [15:0] breg; // 16-bit register to store the multiplier.
reg [31:0] yout_r; // 32-bit register to store the product.
reg done_r; // 1-bit register to store the multiplication completion flag.

// Step 3: Shift Count Register Update
// Update the shift count register i on every positive edge of the clock signal clk or the falling edge of the reset signal rst_n.
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, set i to 0.
    if (!rst_n) begin
        i <= 0;
    end 
    // If the start signal start is active and i is less than 17, increment i by 1.
    else if (start && i < 17) begin
        i <= i + 1;
    end 
    // If the start signal start is inactive, reset i to 0.
    else if (!start) begin
        i <= 0;
    end
end

// Step 4: Multiplication Completion Flag Generation
// Update the multiplication completion flag done_r on every positive edge of the clock signal clk or the falling edge of the reset signal rst_n.
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, set done_r to 0.
    if (!rst_n) begin
        done_r <= 0;
    end 
    // If i is equal to 16, set done_r to 1.
    else if (i == 16) begin
        done_r <= 1;
    end 
    // If i is equal to 17, reset done_r to 0.
    else if (i == 17) begin
        done_r <= 0;
    end
end

// Step 5: Shift and Accumulate Operation
// Perform the shift and accumulate operation on every positive edge of the clock signal clk or the falling edge of the reset signal rst_n.
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, reset areg, breg, and yout_r to 0.
    if (!rst_n) begin
        areg <= 0;
        breg <= 0;
        yout_r <= 0;
    end 
    // If the start signal start is active, start the multiplication operation.
    else if (start) begin
        // When i is 0, store ain and bin in areg and breg, respectively.
        if (i == 0) begin
            areg <= ain;
            breg <= bin;
        end 
        // For i greater than 0 and less than 17, if the bit at position i-1 in areg is high, accumulate the shifted value of breg in yout_r.
        else if (i > 0 && i < 17) begin
            if (areg[i-1] == 1) begin
                yout_r <= yout_r + (breg << (i-1));
            end
        end
    end
end

// Step 6: Output Assignment
// Assign the product output yout the value of the product register yout_r.
assign yout = yout_r;
assign done = done_r;

endmodule