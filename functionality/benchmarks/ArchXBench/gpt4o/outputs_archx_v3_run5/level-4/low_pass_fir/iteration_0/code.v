// Define the lowpass_fir module with parameterizable DATA_W, TAP_CNT, and GAIN_W

module lowpass_fir #(
    parameter DATA_W  = 16,   // Bit width of input sample
    parameter TAP_CNT = 31,   // Odd number of FIR taps
    parameter GAIN_W  = 4     // Bit growth to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Declare coefficients array
    reg [DATA_W-1:0] COEFFS [0:TAP_CNT-1];

    // Step 3: Register and Wire Declarations
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for input samples
    reg [DATA_W+GAIN_W-1:0] mac_result;       // MAC operation result
    integer i;

    // Step 4: Shift Register for Data Samples
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift input samples through the shift register
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 5 & 6: Symmetric Taps and Multiplier Reuse, MAC Operations
    always @(*) begin
        mac_result = 0;
        for (i = 0; i < (TAP_CNT/2); i = i + 1) begin
            mac_result = mac_result + (shift_reg[i] + shift_reg[TAP_CNT-1-i]) * COEFFS[i];
        end
        // Handle the middle tap separately if TAP_CNT is odd
        if (TAP_CNT % 2 == 1) begin
            mac_result = mac_result + shift_reg[TAP_CNT/2] * COEFFS[TAP_CNT/2];
        end
    end

    // Step 7: Output Valid Signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            data_out <= 0;
        end else if (valid_in) begin
            valid_out <= 1;
            data_out <= mac_result;
        end else begin
            valid_out <= 0;
        end
    end

    // Step 8: Edge Handling
    // Implicit zero-extension is naturally handled by the shift register logic.

    // Step 9: Optional Coefficient Reloading
    // Implement a simple mechanism for coefficient reloading (if needed)
    // This is just a placeholder and should be connected to an actual reload mechanism
    reg reload_coeffs;
    always @(posedge clk) begin
        if (reload_coeffs) begin
            // Load new coefficients here
            // COEFFS[i] <= new_coeff_value;
        end
    end

    // Step 10: Optional Decimation (Placeholder)
    // Implement decimation logic if needed
    // This is a basic framework for decimation, which should be elaborated further
    reg [1:0] decimation_factor;
    always @(posedge clk) begin
        // Implement decimation logic based on decimation_factor here
    end

    // Step 11: Output Path (Saturation/Rounding)
    // Add saturation or rounding logic if needed to handle overflow
    always @(*) begin
        // This is a placeholder for saturation/rounding logic
        // data_out = (condition) ? saturated_value : rounded_value;
    end

endmodule