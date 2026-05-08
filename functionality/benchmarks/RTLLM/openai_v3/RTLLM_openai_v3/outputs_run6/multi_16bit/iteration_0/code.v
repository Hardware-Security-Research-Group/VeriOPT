module multi_16bit (
    // Step 1: Module Declaration
    input clk,                      // Clock signal
    input rst_n,                    // Active-low reset signal
    input start,                    // Start signal for multiplication
    input [15:0] ain,               // 16-bit multiplicand input
    input [15:0] bin,               // 16-bit multiplier input
    output reg [31:0] yout,         // 32-bit product output
    output reg done                 // Completion flag
);

    // Step 2: Register and Wire Declaration
    reg [4:0] i;                    // 5-bit shift count register
    reg done_r;                     // Completion flag register
    reg [15:0] areg, breg;          // Registers for multiplicand and multiplier
    reg [31:0] yout_r;              // Register for accumulated product

    // Step 3: Data Bit Control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Reset shift count
            i <= 5'd0;
        end else if (start) begin
            // Start condition: Increment shift count if less than 17
            if (i < 5'd17) begin
                i <= i + 1'd1;
            end
        end else begin
            // Reset shift count if start is inactive
            i <= 5'd0;
        end
    end

    // Step 4: Multiplication Completion Flag Generation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear done flag
            done_r <= 1'b0;
        end else if (i == 5'd16) begin
            // Set done flag when multiplication is complete
            done_r <= 1'b1;
        end else if (i == 5'd17) begin
            // Clear done flag after completion
            done_r <= 1'b0;
        end
    end

    // Step 5: Shift and Accumulate Operation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear registers
            areg <= 16'd0;
            breg <= 16'd0;
            yout_r <= 32'd0;
        end else if (start) begin
            if (i == 5'd0) begin
                // Initial state: Load multiplicand and multiplier
                areg <= ain;
                breg <= bin;
                yout_r <= 32'd0;
            end else if (i > 0 && i < 5'd17) begin
                // Shift and accumulate if bit at i-1 in areg is high
                if (areg[i-1]) begin
                    yout_r <= yout_r + (breg << (i-1));
                end
            end
        end
    end

    // Step 6: Output Assignment
    assign yout = yout_r;           // Assign accumulated product to output
    assign done = done_r;           // Assign completion flag to output

endmodule