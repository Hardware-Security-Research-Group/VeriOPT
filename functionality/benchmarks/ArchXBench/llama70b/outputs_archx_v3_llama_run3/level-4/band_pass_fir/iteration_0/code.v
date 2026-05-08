// Step 1: Define the module and parameters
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

// Step 2: Implement the FIR filter coefficients
reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 3: Design the FIR filter architecture
// Using a direct form architecture
reg [DATA_W+GAIN_W-1:0] data_out_reg;
reg [DATA_W-1:0] data_in_reg;
reg [DATA_W+GAIN_W-1:0] acc [0:TAP_CNT-1];

// Step 4: Implement the filter stages
// Using a MAC operation for each filter stage
always @(posedge clk) begin
    if (rst) begin
        // Reset the filter stages
        for (int i = 0; i < TAP_CNT; i++) begin
            acc[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the input data and coefficients
        for (int i = TAP_CNT-1; i > 0; i--) begin
            acc[i] <= acc[i-1];
        end
        acc[0] <= data_in_reg * COEFFS[0];
        
        // Calculate the output
        data_out_reg <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            data_out_reg <= data_out_reg + acc[i];
        end
        
        // Update the input data register
        data_in_reg <= data_in;
    end
end

// Step 5: Handle edge cases
// Implicit zero-extension (zero-padding) for the input data
assign valid_out = (valid_in && (data_in_reg != 0)) || (data_out_reg != 0);

// Step 6: Implement the data path
// Output the filtered data
always @(posedge clk) begin
    if (rst) begin
        data_out <= 0;
    end else if (valid_out) begin
        data_out <= data_out_reg;
    end
end

// Step 7: Implement the control logic
// Control the data path and filter stages
always @(posedge clk) begin
    if (rst) begin
        // Reset the control logic
    end else if (valid_in) begin
        // Update the control logic
    end
end

// Step 8: Test and verify the design
// (No testbench or test module is included)

// Step 9: Optimize the design
// (No optimization is included)

endmodule