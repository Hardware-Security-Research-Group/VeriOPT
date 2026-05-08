module multi_16bit (
    input clk,             // Chip clock signal
    input rst_n,           // Active-low reset signal
    input start,           // Start signal to initiate multiplication
    input [15:0] ain,      // Multiplicand input
    input [15:0] bin,      // Multiplier input
    output reg [31:0] yout,// Product output
    output reg done        // Completion flag for multiplication
);

    // Step 1: Declare internal registers for shift count, completion flag, multiplicand, multiplier, and accumulated product
    reg [4:0] i;            // Register to keep track of shift count (0-17)
    reg done_r;             // Register for multiplication completion flag
    reg [15:0] areg;        // Register to store multiplicand
    reg [15:0] breg;        // Register to store multiplier
    reg [31:0] yout_r;      // Register to store accumulated product

    // Step 2: Data Bit Control Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Set shift count to 0
            i <= 0;
        end else if (start) begin
            // If start is high and shift count is less than 17, increment shift count
            if (i < 17) begin
                i <= i + 1;
            end
        end else begin
            // If start is low, reset shift count to 0
            i <= 0;
        end
    end

    // Step 3: Multiplication Completion Flag
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Set completion flag to 0
            done_r <= 0;
        end else begin
            // Set completion flag based on shift count
            if (i == 16) begin
                done_r <= 1;
            end else if (i == 17) begin
                done_r <= 0;
            end
        end
    end

    // Step 4: Shift and Accumulate Operation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear multiplicand, multiplier, and product registers
            areg <= 0;
            breg <= 0;
            yout_r <= 0;
        end else if (start) begin
            // Start condition: Perform shift and accumulate operation
            if (i == 0) begin
                // Initial load: Store ain to areg and bin to breg
                areg <= ain;
                breg <= bin;
            end else if (i > 0 && i < 17) begin
                // Accumulation logic: If areg[i-1] is high, accumulate breg shifted left by (i-1) to product
                if (areg[i-1]) begin
                    yout_r <= yout_r + (breg << (i-1));
                end
            end
        end
    end

    // Step 5: Output Assignment
    // Assign the value of accumulated product to yout
    always @(*) begin
        yout = yout_r;
        done = done_r;
    end

endmodule