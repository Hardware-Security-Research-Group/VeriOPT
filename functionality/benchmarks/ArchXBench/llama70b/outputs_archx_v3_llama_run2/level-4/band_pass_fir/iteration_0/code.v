// Step 1: Define the parameters and inputs/outputs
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

// Step 2: Implement the FIR filter
reg [DATA_W-1:0] data_reg; // Register to store the current input sample
reg [DATA_W-1:0] shift_reg [TAP_CNT-1:0]; // Shift register to store the previous TAP_CNT-1 input samples

// Step 3: Implement the coefficient storage
reg [DATA_W-1:0] coeffs [TAP_CNT-1:0]; // ROM to store the band-pass FIR coefficients

// Step 4: Implement the edge handling
// Implicit zero-extension (zero-padding) is handled by the shift register

// Step 5: Implement the datapath
reg [DATA_W+GAIN_W-1:0] datapath; // Extended datapath width to avoid overflow

// Step 6: Implement the pipeline
reg [DATA_W+GAIN_W-1:0] pipeline [TAP_CNT-1:0]; // Pipeline with TAP_CNT-1 stages

// Step 7: Implement the valid signal generation
reg valid_out_reg; // Register to store the valid_out signal

// Step 8: Implement the output generation
reg [DATA_W+GAIN_W-1:0] data_out_reg; // Register to store the data_out signal

// Step 9: Implement the reset logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_reg <= 0;
        for (int i = 0; i < TAP_CNT-1; i++) begin
            shift_reg[i] <= 0;
        end
        datapath <= 0;
        for (int i = 0; i < TAP_CNT-1; i++) begin
            pipeline[i] <= 0;
        end
        valid_out_reg <= 0;
        data_out_reg <= 0;
    end else begin
        // Step 2: Implement the FIR filter
        data_reg <= data_in;
        for (int i = TAP_CNT-2; i >= 0; i--) begin
            shift_reg[i+1] <= shift_reg[i];
        end
        shift_reg[0] <= data_reg;

        // Step 6: Implement the pipeline
        for (int i = TAP_CNT-2; i >= 0; i--) begin
            pipeline[i+1] <= pipeline[i];
        end
        pipeline[0] <= datapath;

        // Step 7: Implement the valid signal generation
        valid_out_reg <= valid_in;

        // Step 8: Implement the output generation
        datapath <= 0;
        for (int i = 0; i < TAP_CNT-1; i++) begin
            datapath <= datapath + (shift_reg[i] * coeffs[i]);
        end
        data_out_reg <= datapath;
    end
end

// Step 10: Test and verify the design (not implemented in this code)

assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

endmodule