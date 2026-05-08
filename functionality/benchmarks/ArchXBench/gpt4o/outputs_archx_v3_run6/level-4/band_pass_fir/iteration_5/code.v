module bandpass_fir #(
    parameter DATA_W  = 16,   // Bit width of input sample
    parameter TAP_CNT = 31,   // Odd number of FIR taps (31–255)
    parameter GAIN_W  = 4     // Bit growth to avoid overflow
) (
    input                         clk,        // Clock signal
    input                         rst,        // Synchronous reset (active-high)
    input                         valid_in,   // Input-sample valid
    input      [DATA_W-1:0]       data_in,    // Serial input sample stream
    output reg                    valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out   // Filtered sample (extended width)
);

    // Step 2: Declare internal registers and wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];      // Shift register for input samples
    reg [DATA_W+GAIN_W-1:0] accum;                 // Accumulator for MAC results
    reg [DATA_W+GAIN_W-1:0] coeffs [0:TAP_CNT-1];  // Coefficient storage
    reg valid_delay;                               // Delay register for valid signal

    integer i;  // Loop variable

    // Initialize coefficients (example initialization)
    initial begin
        for (i = 0; i < TAP_CNT; i = i + 1) begin
            coeffs[i] = {DATA_W+GAIN_W{1'b0}};  // Corrected: Initialize coefficients if required
        end
    end

    // Step 6: Handle reset logic
    always @(posedge clk or posedge rst) begin  // Corrected: Added posedge rst for synchronous reset
        if (rst) begin
            // Reset all registers to their initial state
            valid_out <= 0;
            valid_delay <= 0;
            accum <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end
        else begin
            // Step 3: Implement shift register logic
            if (valid_in) begin
                for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                end
                shift_reg[0] <= data_in;  // Load new data into shift register

                // Step 4: Implement FIR filtering logic (MAC operation)
                accum = 0;  // Corrected: Use blocking assignment to reset accumulator within the same clock cycle
                for (i = 0; i < TAP_CNT; i = i + 1) begin
                    accum = accum + (shift_reg[i] * coeffs[i]);  // Corrected: Use blocking assignment for consistent accumulation
                end

                // Step 5: Manage output and valid signal
                data_out <= accum;  // Assign calculated value to data_out
                valid_out <= valid_delay;  // Delay the valid signal to sync with data_out
            end
            // Update valid delay register
            valid_delay <= valid_in;
        end
    end

endmodule