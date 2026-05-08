module conv1d #(
    parameter DATA_W      = 8,  // Bit width of input sample
    parameter KERNEL_SIZE = 5,  // Length of the convolution kernel
    parameter GAIN_W      = 4   // Bit growth to avoid overflow
) (
    input                       clk,         // Clock signal
    input                       rst,         // Synchronous reset (active-high)
    input                       valid_in,    // Input-sample valid
    input      [DATA_W-1:0]     data_in,     // Serial input sample stream
    output reg                  valid_out,   // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out  // Convolved sample (extended width)
);

    // Step 2: Declare shift register array to hold sliding window of input samples
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1];

    // Step 3: Declare array for coefficients
    reg signed [DATA_W-1:0] coeffs [0:KERNEL_SIZE-1];

    // Step 4: Declare accumulator with sufficient width
    reg signed [DATA_W+GAIN_W+31:0] accumulator;
    
    // Step 7: Optional Feature - Implement runtime coefficient loading
    reg [DATA_W-1:0] config_coeffs [0:KERNEL_SIZE-1];
    reg coeff_load_enable;

    integer i;

    // Step 2: Shift Register Implementation
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset logic
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= 0;
            end
            valid_out <= 0;
        end else if (valid_in) begin
            // Shift input data into shift register
            for (i = KERNEL_SIZE-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 4: Multiply-Accumulate Logic
    always @(posedge clk) begin
        if (rst) begin
            accumulator <= 0;
        end else if (valid_in) begin
            accumulator <= 0;  // Reset accumulator at the start of each valid input
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                accumulator <= accumulator + shift_reg[i] * coeffs[i];
            end
        end
    end

    // Step 5: Output Generation
    always @(posedge clk) begin
        if (rst) begin
            data_out <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            data_out <= accumulator[DATA_W+GAIN_W-1:0];  // Truncate to fit output width
            valid_out <= 1;  // Set valid_out high after pipeline is full
        end
    end

    // Step 3: Initialize Coefficients (Example Hardcoded Coefficients)
    initial begin
        coeffs[0] = 8'h01;  // Example coefficient values
        coeffs[1] = 8'h02;
        coeffs[2] = 8'h03;
        coeffs[3] = 8'h04;
        coeffs[4] = 8'h05;
    end

    // Step 7: Optional Feature - Load coefficients dynamically
    always @(posedge clk) begin
        if (coeff_load_enable) begin
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                coeffs[i] <= config_coeffs[i];
            end
        end
    end

endmodule