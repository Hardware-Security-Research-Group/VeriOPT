module highpass_fir #(
    parameter DATA_W  = 16,  // Bit width of input sample
    parameter TAP_CNT = 31,  // Number of FIR taps (must be odd, 15–127)
    parameter GAIN_W  = 4    // Bit growth to avoid overflow
) (
    input                       clk,       // Clock signal
    input                       rst,       // Synchronous reset (active-high)
    input                       valid_in,  // Input-sample valid
    input      [DATA_W-1:0]     data_in,   // Serial input sample stream
    output reg                  valid_out, // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Step 2: Declare shift register array to hold incoming samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];

    // Step 3: Declare registers for MAC operation
    reg [DATA_W+GAIN_W-1:0] mac_result;
    wire [DATA_W+GAIN_W-1:0] product;
    
    // Step 7: Define FIR coefficients (Assuming coefficients are provided externally)
    wire [DATA_W-1:0] COEFFS [0:TAP_CNT-1];
    
    // Step 2: Shift Register Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 6: Reset Logic - Initialize shift registers
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift data into the register array
            integer j;
            for (j = TAP_CNT-1; j > 0; j = j - 1) begin
                shift_reg[j] <= shift_reg[j-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Step 3: Multiply-Accumulate Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 6: Reset Logic - Initialize MAC result
            mac_result <= 0;
        end else if (valid_in) begin
            // Perform multiply-accumulate operation
            integer k;
            mac_result <= 0;
            for (k = 0; k < TAP_CNT; k = k + 1) begin
                mac_result <= mac_result + (shift_reg[k] * COEFFS[k]);
            end
        end
    end

    // Step 4: Output Logic and Step 5: Valid Signal Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 6: Reset Logic - Initialize output signals
            data_out <= 0;
            valid_out <= 0;
        end else begin
            data_out <= mac_result;
            valid_out <= valid_in; // Output is valid when input is valid and MAC is complete
        end
    end

endmodule

// Note: COEFFS should be assigned with actual high-pass FIR coefficients externally or via separate logic.