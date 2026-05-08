module multi_16bit(
    input clk,
    input rst_n,
    input start,
    input [15:0] ain,
    input [15:0] bin,
    output [31:0] yout,
    output done
);

// Step 1: Parameter Declaration
parameter WIDTH = 16;

// Step 2: Register Declaration
reg [WIDTH-1:0] areg; // multiplicand register
reg [WIDTH-1:0] breg; // multiplier register
reg [31:0] yout_r; // product register
reg [4:0] i; // shift count register
reg done_r; // multiplication completion flag

// Step 3: Data Bit Control
always @(posedge clk or negedge rst_n) begin
    // Step 3.1: Update shift count register (i) on every positive edge of the clock signal (clk) or the falling edge of the reset signal (rst_n)
    if (!rst_n) begin
        // Step 3.2: If the reset signal (rst_n) is low, set the shift count register (i) to 0
        i <= 0;
        areg <= 0;
        breg <= 0;
        yout_r <= 0;
        done_r <= 0;
    end else begin
        // Step 3.3: If the start signal is active (start) and the shift count register (i) is less than 17, increment the shift count register (i) by 1
        if (start) begin
            if (i < 17) begin
                i <= i + 1;
            end else begin
                i <= 0;
            end
        end else begin
            // Step 3.4: If the start signal is inactive (!start), reset the shift count register (i) to 0
            i <= 0;
        end
        
        // Step 3.5: If the shift count register (i) is 0, store the multiplicand (ain) and multiplier (bin) in the respective registers (areg and breg)
        if (i == 0) begin
            areg <= ain;
            breg <= bin;
        end
        
        // Step 3.6: For shift counts greater than 0 and less than 17, if the bit at position i-1 in the multiplicand register (areg) is high, accumulate the shifted value of the multiplier register (breg) by shifting it left by i-1 positions and appending zeros at the least significant bit positions
        if (i > 0 && i < 17) begin
            if (areg[i-1] == 1) begin
                yout_r <= yout_r + (breg << (i-1));
            end
        end
        
        // Step 3.7: If the shift count register (i) is equal to 16, indicating the completion of the multiplication operation, set the multiplication completion flag (done_r) to 1
        if (i == 16) begin
            done_r <= 1;
        end else if (i == 17) begin
            // Step 3.8: If the shift count register (i) is equal to 17, reset the multiplication completion flag (done_r) to 0
            done_r <= 0;
        end
    end
end

// Step 4: Output Assignment
assign yout = yout_r;
assign done = done_r;

endmodule