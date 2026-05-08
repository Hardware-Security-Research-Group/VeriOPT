module bandpass_fir #(
    parameter DATA_W  = 16,        // Bit width of input sample
    parameter TAP_CNT = 31,        // Odd number of FIR taps (31–255)
    parameter GAIN_W  = 4          // Bit growth to avoid overflow
) (
    input                       clk,          // Clock signal
    input                       rst,          // Synchronous reset (active-high)
    input                       valid_in,     // Input-sample valid
    input      [DATA_W-1:0]     data_in,      // Serial input sample stream
    output reg                  valid_out,    // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out   // Filtered sample (extended width)
);

    // Step 2: Declare the Shift Register to store the incoming samples
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];

    // Step 3: Coefficient Storage (Example for ROM-based coefficients)
    reg [DATA_W-1:0] coeffs [0:TAP_CNT-1] = '{ // Initialize with FIR coefficients
        /* Coefficients should be defined here */
    };

    // Step 4: Declare variables for Multiply-Accumulate (MAC) Logic
    integer i;
    reg [DATA_W+GAIN_W-1:0] mac_result;

    // Step 5 and Step 6: Implement Control Logic and Output Logic
    always @(posedge clk) begin
        if (rst) begin
            // Reset logic
            valid_out <= 0;
            mac_result <= 0;
            // Reset the shift register
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Update Shift Register
            shift_reg[0] <= data_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            
            // Perform MAC Operation
            mac_result <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                mac_result <= mac_result + (shift_reg[i] * coeffs[i]);
            end
            
            // Update Output Logic
            data_out <= mac_result;
            valid_out <= 1;
        end else begin
            // Set valid_out to 0 when input is not valid
            valid_out <= 0;
        end
    end

endmodule