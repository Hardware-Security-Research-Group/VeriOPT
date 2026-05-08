// Implementation Step 1: Declare parameters and signals
module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Implementation Step 2: Generate coefficients
reg [DATA_W-1:0] coeffs [0:TAP_CNT-1];

// Implementation Step 3: Implement FIR filter
reg [DATA_W-1:0] delay_line [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] product [0:TAP_CNT-1];

// Implementation Step 4: Perform arithmetic operations
reg [DATA_W+GAIN_W-1:0] sum;

// Implementation Step 5: Implement pipeline and latency
reg [DATA_W-1:0] pipeline [0:TAP_CNT-2];

// Implementation Step 6: Handle edge cases
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset coefficients, delay line, and pipeline
        for (int i = 0; i < TAP_CNT; i++) begin
            coeffs[i] <= 0;
            delay_line[i] <= 0;
        end
        for (int i = 0; i < TAP_CNT-1; i++) begin
            pipeline[i] <= 0;
        end
    end else begin
        // Shift delay line and pipeline
        for (int i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        for (int i = TAP_CNT-2; i > 0; i--) begin
            pipeline[i] <= pipeline[i-1];
        end

        // Load input sample into delay line
        if (valid_in) begin
            delay_line[0] <= data_in;
            pipeline[0] <= data_in;
        end

        // Perform convolution operation
        sum <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            product[i] <= delay_line[i] * coeffs[i];
            sum <= sum + product[i];
        end

        // Assign output
        if (valid_in && (pipeline[TAP_CNT-2] != 0)) begin
            valid_out <= 1;
            data_out <= sum;
        end else begin
            valid_out <= 0;
            data_out <= 0;
        end
    end
end

// Implementation Step 7: Load and update coefficients
// For this example, we assume coefficients are pre-loaded
// and do not need to be updated at runtime

// Implementation Step 8: Create top-level module
// The top-level module is already defined at the beginning of this code block

endmodule