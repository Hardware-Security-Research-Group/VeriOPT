module highpass_fir #(
    parameter DATA_W  = 16,                      // Bit width of input sample
    parameter TAP_CNT = 31,                      // Number of FIR taps
    parameter GAIN_W  = 4                        // Bit growth to avoid overflow
) (
    input                       clk,             // Clock signal
    input                       rst,             // Synchronous reset (active-high)
    input                       valid_in,        // Input-sample valid
    input      [DATA_W-1:0]     data_in,         // Serial input sample stream
    output reg                  valid_out,       // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out      // Filtered sample (extended width)
);

    // Step 2: Declare shift register for input samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
    
    // Step 3: Declare coefficient memory
    reg signed [DATA_W-1:0] coeffs_mem [0:TAP_CNT-1]; // Initialize with actual coefficients elsewhere

    // Step 4: Declare MAC result accumulator
    reg signed [DATA_W+GAIN_W-1:0] mac_result;

    // Step 5: Declare valid signal shift register
    reg valid_shift_reg [0:TAP_CNT-1];

    integer i;

    // Step 6: Shift Register Logic
    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            shift_reg[0] <= data_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
        end
    end

    // Step 7: MAC Operation Logic
    always @(posedge clk) begin
        if (rst) begin
            mac_result <= 0;
        end else begin
            mac_result <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                mac_result <= mac_result + shift_reg[i] * coeffs_mem[i];
            end
        end
    end

    // Step 8: Valid Signal Propagation
    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                valid_shift_reg[i] <= 0;
            end
            valid_out <= 0;
        end else begin
            valid_shift_reg[0] <= valid_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                valid_shift_reg[i] <= valid_shift_reg[i-1];
            end
            valid_out <= valid_shift_reg[TAP_CNT-1];
        end
    end

    // Step 9: Output Assignment
    always @(posedge clk) begin
        if (rst) begin
            data_out <= 0;
        end else begin
            if (valid_out) begin
                data_out <= mac_result;
            end
        end
    end

endmodule