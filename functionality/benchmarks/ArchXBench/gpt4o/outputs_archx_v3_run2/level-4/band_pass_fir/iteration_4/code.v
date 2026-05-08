// Top-level module: Bandpass FIR Filter
module bandpass_fir #(
    parameter DATA_W  = 16,  // Bit width of input sample
    parameter TAP_CNT = 31,  // Odd number of FIR taps
    parameter GAIN_W  = 4    // Bit growth to prevent overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Step 2: Coefficient Initialization
    // Initialize FIR filter coefficients (example ROM-based mechanism shown)
    reg [DATA_W-1:0] coeffs [0:TAP_CNT-1];
    initial begin
        // Load coefficients (example values)
        // Ensure all coefficients are initialized correctly
        coeffs[0] = 16'h0001;  // Example coefficient values
        coeffs[1] = 16'h0002;  // Example
        // Initialize remaining coefficients
        integer j;
        for (j = 2; j < TAP_CNT; j = j + 1) begin
            coeffs[j] = 0; // Initialize remaining coefficients
        end
    end

    // Step 3: Shift Register Logic
    // Declare and implement the shift register to store incoming data samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Clear the shift register on reset
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift in new sample if valid
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Logic
    // Implement the MAC operation
    reg [DATA_W+GAIN_W-1:0] accumulator;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
        end else if (valid_in) begin
            accumulator <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                accumulator <= accumulator + (shift_reg[i] * coeffs[i]);
            end
        end
    end

    // Step 5: Output Generation
    // After initial latency, output valid data
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            data_out <= 0;
        end else begin
            valid_out <= valid_in;  // Assume valid_out follows valid_in after initial latency
            data_out <= accumulator;
        end
    end

    // Step 7: Edge Handling
    // No explicit zero-padding needed since shift register handles edge cases

endmodule