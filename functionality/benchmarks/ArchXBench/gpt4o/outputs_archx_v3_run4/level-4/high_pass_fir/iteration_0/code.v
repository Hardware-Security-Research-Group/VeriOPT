// Verilog code for high-pass FIR filter module with specified functionality

module highpass_fir #(
    parameter DATA_W  = 16,      // Bit width of input sample
    parameter TAP_CNT = 31,      // Odd number of FIR taps (15–127)
    parameter GAIN_W  = 4        // Bit growth to avoid overflow
) (
    input                       clk,          // Clock signal
    input                       rst,          // Synchronous reset (active-high)
    input                       valid_in,     // Input-sample valid
    input      [DATA_W-1:0]     data_in,      // Serial input sample stream
    output reg                  valid_out,    // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out   // Filtered sample (extended width)
);

    // Local parameter for coefficients
    localparam integer COEFFS[TAP_CNT] = '{-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 31,
                                           -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1};
    // Example coefficients, ensure they sum to zero for high-pass nature

    // Declare registers and wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for samples
    reg [DATA_W+GAIN_W-1:0] accumulator;      // Accumulator for MAC operations
    integer i;                                // Loop variable for shift and MAC

    // Add a counter to manage latency
    reg [$clog2(TAP_CNT)-1:0] latency_counter; // Counter for managing pipeline latency

    // Implementation step 1: Initialize shift register, accumulator, and latency counter
    always @(posedge clk) begin
        if (rst) begin
            // Reset logic
            valid_out <= 0;
            data_out <= 0;
            accumulator <= 0;
            latency_counter <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Step 2: Shift in new sample
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;

            // Step 3: MAC operation
            accumulator <= 0; // Reset accumulator
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                accumulator <= accumulator + shift_reg[i] * COEFFS[i];
            end

            // Step 4: Manage latency
            if (latency_counter < TAP_CNT - 1) begin
                latency_counter <= latency_counter + 1;
                valid_out <= 0;
            end else begin
                // Step 5: Generate output
                data_out <= accumulator;
                valid_out <= 1;  // Set valid output
            end
        end else begin
            valid_out <= 0;  // Maintain valid_out low if no valid input
        end
    end

endmodule