// Step 1: Declare the module with input and output ports
module multi_16bit(
    input clk, 
    input rst_n,
    input start,
    input [15:0] ain, 
    input [15:0] bin, 
    output [31:0] yout,
    output reg done
  );

// Step 2: Declare registers and wires
reg [15:0] areg;
reg [15:0] breg;
reg [31:0] yout_r;
reg [3:0] i;

// Step 3: Implement data bit control
// Update the shift count register i on every positive edge of the clock signal clk or the falling edge of the reset signal rst_n
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, set the shift count register i to 0
    if (!rst_n) begin
        i <= 0;
        areg <= 0;
        breg <= 0;
        yout_r <= 0;
    end 
    // If the start signal is active and the shift count register i is less than 17, increment the shift count register i by 1
    else if (start && i < 17) begin
        i <= i + 1;
        // If the shift count register i is 1, store the multiplicand ain and multiplier bin in the respective registers areg and breg
        if (i == 1) begin
            areg <= ain;
            breg <= bin;
        end
        // If the shift count register i is greater than 1 and less than 17, perform the shift and accumulate operation
        if (i > 1 && i < 17) begin
            // If the bit at position i-1 in the multiplicand register areg is high, accumulate the shifted value of the multiplier register breg
            if (areg[i-2]) begin
                yout_r <= yout_r + (breg << (i-1));
            end
        end
    end 
    // If the start signal is inactive, reset the shift count register i to 0
    else if (!start) begin
        i <= 0;
    end
end

// Step 4: Implement multiplication completion flag generation
// Update the multiplication completion flag done_r on every positive edge of the clock signal clk or the falling edge of the reset signal rst_n
always @(posedge clk or negedge rst_n) begin
    // If the reset signal rst_n is low, set the multiplication completion flag done_r to 0
    if (!rst_n) begin
        done <= 0;
    end 
    // If the shift count register i is equal to 16, set the multiplication completion flag done_r to 1
    else if (i == 16) begin
        done <= 1;
    end 
    // If the shift count register i is equal to 17, reset the multiplication completion flag done_r to 0
    else if (i == 17) begin
        done <= 0;
    end
end

// Step 5: Implement output assignment
// Assign the product output yout the value of the product register yout_r
assign yout = yout_r;

endmodule