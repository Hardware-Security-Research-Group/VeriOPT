module bandpass_fir #(
    parameter DATA_W  = 16,                    // Bit width of input sample
    parameter TAP_CNT = 31,                    // Number of FIR taps
    parameter GAIN_W  = 4                      // Bit growth to avoid overflow
) (
    input                       clk,           // Clock signal
    input                       rst,           // Synchronous reset (active-high)
    input                       valid_in,      // Input-sample valid
    input      [DATA_W-1:0]     data_in,       // Serial input sample stream
    output reg                  valid_out,     // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out    // Filtered sample (extended width)
);

    // Define the coefficients for the FIR filter
    // These should be set according to the desired filter characteristics
    // For simplicity, using a fixed set of coefficients as an example
    parameter signed [DATA_W-1:0] COEFFS [0:TAP_CNT-1] = '{/* coefficients */};

    // Declare shift register for input samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];

    // Declare accumulator for MAC operation
    reg signed [DATA_W+GAIN_W-1:0] accumulator;

    // Fix: Correct reset logic and ensure proper initialization
    integer i;
    always @(posedge clk) begin
        if (rst) begin
            // Initialize shift register on reset
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift data and load new sample
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Fix: Correct Multiply-Accumulate (MAC) logic
    always @(posedge clk) begin
        if (rst) begin
            // Reset accumulator on reset
            accumulator <= 0;
        end else if (valid_in) begin
            // Perform MAC operation
            accumulator <= 0;  // Reset accumulator for new MAC operation
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                accumulator <= accumulator + shift_reg[i] * COEFFS[i];
            end
        end
    end

    // Fix: Ensure valid_out is correctly managed
    always @(posedge clk) begin
        if (rst) begin
            // Reset output on reset
            data_out <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            // Present valid output after MAC operation
            data_out <= accumulator;
            valid_out <= 1;
        end else begin
            valid_out <= 0;  // Clear valid signal when not processing
        end
    end

endmodule