// Module to implement the band-pass FIR filter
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

// Step 1: Define the module and parameters
// Define the coefficients for the FIR filter
reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 2: Implement the FIR filter coefficients
// Initialize the coefficients to 0
// Fix: Initialize coefficients to 0 using an initial block
initial begin
    // Fix: Initialize coefficients to 0
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = 0; // Initialize coefficients to 0
    end
end

// Step 3: Design the FIR filter architecture
// Define the data path for the FIR filter
reg [DATA_W+GAIN_W-1:0] data_out_reg;
reg [DATA_W-1:0] data_in_reg;
reg [DATA_W+GAIN_W-1:0] acc [0:TAP_CNT-1];

// Step 4: Implement the filter stages
// Calculate the output of the FIR filter
// Fix: Use a separate always block to update the filter stages
always @(posedge clk) begin
    if (rst) begin
        // Reset the filter stages
        // Fix: Reset the filter stages to 0
        for (int i = 0; i < TAP_CNT; i++) begin
            acc[i] <= 0;
        end
        data_in_reg <= 0;
        data_out_reg <= 0;
    end else if (valid_in) begin
        // Shift the input data and coefficients
        // Fix: Update the input data register
        data_in_reg <= data_in;
        
        // Calculate the output of the FIR filter
        // Fix: Calculate the output using a MAC operation
        for (int i = TAP_CNT-1; i > 0; i--) begin
            acc[i] <= acc[i-1];
        end
        acc[0] <= data_in * COEFFS[0];
        
        // Calculate the output
        // Fix: Calculate the output using a MAC operation
        data_out_reg <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            // Fix: Use a MAC operation to calculate the output
            data_out_reg <= data_out_reg + (data_in_reg * COEFFS[i]);
        end
    end
end

// Step 5: Handle edge cases
// Handle the edge cases for the FIR filter
// Fix: Handle edge cases more carefully
reg valid_out_reg;
// Fix: Use a separate always block to update the valid_out signal
always @(posedge clk) begin
    if (rst) begin
        valid_out_reg <= 0;
    end else if (valid_in) begin
        valid_out_reg <= 1;
    end else begin
        valid_out_reg <= 0;
    end
end
assign valid_out = valid_out_reg;

// Step 6: Implement the data path
// Implement the data path for the FIR filter
// Fix: Implement the data path more carefully
assign data_out = data_out_reg;

endmodule