// Define the bandpass_fir module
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

// Step 1: Define the module parameters and ports
// (Already defined in the module declaration)

// Step 2: Implement the coefficient storage
reg [DATA_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 3: Design the FIR filter datapath
reg [DATA_W-1:0] data_reg [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] mac_reg [0:TAP_CNT-1];

// Step 4: Handle edge cases and zero-extension
reg [DATA_W-1:0] zero_ext [0:TAP_CNT-2];

// Step 5: Implement the pipeline and latency management
reg [TAP_CNT-1:0] latency_counter;
reg valid_out_reg;

// Step 6: Implement the output stage
reg [DATA_W+GAIN_W-1:0] output_reg;

// Step 7: Add synchronization and reset logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the filter to its initial state
        data_reg <= '{default: 0};
        mac_reg <= '{default: 0};
        latency_counter <= 0;
        valid_out_reg <= 0;
        output_reg <= 0;
    end else begin
        // Step 3: Perform the convolution operation
        for (int i = 0; i < TAP_CNT; i++) begin
            if (i == 0) begin
                // Step 3: Multiply the input sample with the first coefficient
                mac_reg[i] <= data_in * COEFFS[i];
            end else begin
                // Step 3: Multiply the delayed input sample with the current coefficient and add to the previous result
                mac_reg[i] <= mac_reg[i-1] + data_reg[i-1] * COEFFS[i];
            end
        end
        
        // Step 4: Handle edge cases and zero-extension
        if (valid_in) begin
            data_reg[TAP_CNT-1] <= data_in;
            for (int i = TAP_CNT-2; i >= 0; i--) begin
                data_reg[i] <= data_reg[i+1];
            end
        end else begin
            // Step 4: Zero-extension
            data_reg[TAP_CNT-1] <= 0;
            for (int i = TAP_CNT-2; i >= 0; i--) begin
                data_reg[i] <= zero_ext[i];
            end
        end
        
        // Step 5: Implement the pipeline and latency management
        if (valid_in) begin
            latency_counter <= latency_counter + 1;
        end
        if (latency_counter == TAP_CNT-1) begin
            valid_out_reg <= 1;
        end else begin
            valid_out_reg <= 0;
        end
        
        // Step 6: Implement the output stage
        output_reg <= mac_reg[TAP_CNT-1];
    end
end

// Step 7: Add synchronization and reset logic
always @(posedge clk) begin
    valid_out <= valid_out_reg;
    data_out <= output_reg;
end

endmodule

// Helper module to generate the band-pass FIR coefficients
module bandpass_fir_coefficients #(
    parameter TAP_CNT = 31
) (
    output reg [15:0] COEFFS [0:TAP_CNT-1]
);

// Generate the band-pass FIR coefficients using a sinc difference
for (genvar i = 0; i < TAP_CNT; i++) begin
    assign COEFFS[i] = (i % 2 == 0) ? 16'd1 : 16'd-1;
end

endmodule

// Helper module to implement the multiplier-accumulator
module mac #(
    parameter DATA_W  = 16,
    parameter GAIN_W  = 4
) (
    input      [DATA_W-1:0] data_in,
    input      [DATA_W-1:0] coefficient,
    output     [DATA_W+GAIN_W-1:0] result
);

assign result = data_in * coefficient;

endmodule