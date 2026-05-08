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
        // Example coefficients, should be replaced with actual values
        16'd1, 16'd2, 16'd3, 16'd4, 16'd5,
        16'd6, 16'd7, 16'd8, 16'd9, 16'd10,
        16'd11, 16'd12, 16'd13, 16'd14, 16'd15,
        16'd16, 16'd17, 16'd18, 16'd19, 16'd20,
        16'd21, 16'd22, 16'd23, 16'd24, 16'd25,
        16'd26, 16'd27, 16'd28, 16'd29, 16'd30,
        16'd31
    };

    // Step 4: Declare variables for Multiply-Accumulate (MAC) Logic
    integer i;
    reg [DATA_W+GAIN_W-1:0] mac_result;

    // Step 5 and Step 6: Implement Control Logic and Output Logic
    always @(posedge clk or posedge rst) begin
        // Fix: Use posedge rst for synchronous reset
        if (rst) begin
            // Reset logic
            valid_out <= 0;
            mac_result <= 0;
            // Reset the shift register
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0; // Initialize all shift registers to zero
            end
        end else if (valid_in) begin
            // Update Shift Register
            shift_reg[0] <= data_in;
            for (i = 1; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1]; // Shift data through the register
            end
            
            // Perform MAC Operation
            mac_result = 0; // Reset MAC result
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                mac_result = mac_result + (shift_reg[i] * coeffs[i]); // Accumulate product
            end
            
            // Update Output Logic
            data_out <= mac_result;
            valid_out <= 1; // Set valid_out high when output is ready
        end else begin
            // Set valid_out to 0 when input is not valid
            valid_out <= 0;
        end
    end

endmodule