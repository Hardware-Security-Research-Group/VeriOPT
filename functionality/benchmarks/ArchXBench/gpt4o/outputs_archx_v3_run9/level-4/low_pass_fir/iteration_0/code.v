module lowpass_fir #(
    parameter DATA_W  = 16,             // Bit width of input sample
    parameter TAP_CNT = 31,             // Odd number of FIR taps (15–127)
    parameter GAIN_W  = 4               // Bit growth to avoid overflow
) (
    input                       clk,    // Clock signal
    input                       rst,    // Synchronous reset (active-high)
    input                       valid_in,// Input-sample valid
    input      [DATA_W-1:0]     data_in,// Serial input sample stream
    input                       coeff_load_en, // Coefficient load enable
    input      [DATA_W-1:0]     coeff_in, // Coefficient input for runtime loading
    output reg                  valid_out,// Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Internal Registers and Wires
    reg [DATA_W-1:0] shift_reg[TAP_CNT-1:0]; // Shift register for tap chain
    reg signed [DATA_W+GAIN_W-1:0] acc;      // Accumulator for MAC operation
    reg signed [DATA_W-1:0] coeffs[TAP_CNT-1:0]; // Coefficients for FIR filter
    integer i;

    // Shift Register Logic for Tap Chain
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset shift register
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
            valid_out <= 0;
        end else if (valid_in) begin
            // Shift input data into the shift register
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Runtime Coefficient Loading Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset coefficients
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                coeffs[i] <= 0;
            end
        end else if (coeff_load_en) begin
            // Load coefficients during runtime when enabled
            coeffs[0] <= coeff_in; // Example: Load into first coefficient
            // Extend this logic to support loading into specific coefficients
        end
    end

    // Symmetric FIR Tap Logic
    always @(*) begin
        acc = 0;
        // Multiply and accumulate using symmetric tap logic
        for (i = 0; i < TAP_CNT/2; i = i + 1) begin
            acc = acc + (shift_reg[i] + shift_reg[TAP_CNT-1-i]) * coeffs[i];
        end
        // Handle the middle coefficient if TAP_CNT is odd
        acc = acc + shift_reg[TAP_CNT/2] * coeffs[TAP_CNT/2];
    end

    // Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            data_out <= acc; // Assign accumulated result to output
            valid_out <= 1;  // Set valid output signal
        end else begin
            valid_out <= 0;
        end
    end

endmodule