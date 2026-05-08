module bandpass_fir #(
    parameter DATA_W  = 16,   // Bit width of input sample
    parameter TAP_CNT = 31,   // Number of FIR taps (odd, 31–255)
    parameter GAIN_W  = 4     // Bit growth to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Step 1: Initialize Coefficients
    reg [DATA_W-1:0] coeffs [0:TAP_CNT-1]; // Coefficient array
    initial begin
        // Example coefficient initialization (replace with actual coefficients)
        coeffs[0] = 16'd1;
        coeffs[1] = 16'd2;
        coeffs[2] = 16'd3;
        // ... (other coefficients)
        coeffs[TAP_CNT-1] = 16'd1;
    end

    // Fix: Ensure shift register and accumulator are correctly declared
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register array
    integer i; // Loop variable

    // Fix: Ensure accumulator is properly declared for MAC operations
    reg [DATA_W+GAIN_W-1:0] acc; // Accumulator for MAC operations

    // Step 5: Reset Logic and Step 6: Edge Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers
            valid_out <= 0;
            data_out <= 0;
            acc <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0; // Zero-padding for edge handling
            end
        end else if (valid_in) begin
            // Step 2: Shift in new data sample
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;

            // Step 3: Perform MAC operation
            acc <= 0; // Clear accumulator
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                acc <= acc + (shift_reg[i] * coeffs[i]); // Fix: Use parentheses for multiplication
            end

            // Step 4: Output Calculation and Validity
            data_out <= acc; // Assign accumulated result to output
            valid_out <= 1;  // Set valid_out high for valid output
        end else begin
            valid_out <= 0; // Reset valid_out when not processing
        end
    end
endmodule