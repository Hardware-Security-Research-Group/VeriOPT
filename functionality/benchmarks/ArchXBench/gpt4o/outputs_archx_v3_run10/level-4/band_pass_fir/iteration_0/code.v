module bandpass_fir #(
    parameter DATA_W  = 16,   // Bit width of input sample
    parameter TAP_CNT = 31,   // Odd number of FIR taps (31–255)
    parameter GAIN_W  = 4     // Bit growth to avoid overflow
) (
    input                       clk,         // Clock signal
    input                       rst,         // Synchronous reset (active-high)
    input                       valid_in,    // Input-sample valid
    input      [DATA_W-1:0]     data_in,     // Serial input sample stream
    output reg                  valid_out,   // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out  // Filtered sample (extended width)
);

    // Internal Registers and Wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for input samples
    reg [DATA_W+GAIN_W-1:0] accumulator;      // Accumulator for MAC operation
    reg [TAP_CNT-1:0] coeffs [0:DATA_W-1];    // FIR coefficients

    integer i;

    // Initialize coefficients (example coefficients, should be parameterized)
    initial begin
        for (i = 0; i < TAP_CNT; i = i + 1) begin
            coeffs[i] = 16'h0001; // Placeholder for actual filter coefficients
        end
    end

    // Step 3: Shift Register Implementation
    always @(posedge clk) begin
        if (rst) begin
            // Initialize shift register to zero on reset
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift the samples through the register
            shift_reg[0] <= data_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
        end
    end

    // Step 4 & 5: Coefficient Multiplication and Accumulation
    always @(posedge clk) begin
        if (rst) begin
            accumulator <= 0;
        end else if (valid_in) begin
            accumulator <= 0; // Reset accumulator for new sample
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                accumulator <= accumulator + (shift_reg[i] * coeffs[i]);
            end
        end
    end

    // Step 6 & 7: Valid Signal Management and Output Assignment
    reg [5:0] sample_counter; // Counter for tracking latency

    always @(posedge clk) begin
        if (rst) begin
            valid_out <= 0;
            sample_counter <= 0;
        end else if (valid_in) begin
            if (sample_counter < TAP_CNT - 1) begin
                sample_counter <= sample_counter + 1;
                valid_out <= 0;
            end else begin
                valid_out <= 1;
                data_out <= accumulator;
            end
        end else begin
            valid_out <= 0;
        end
    end

endmodule