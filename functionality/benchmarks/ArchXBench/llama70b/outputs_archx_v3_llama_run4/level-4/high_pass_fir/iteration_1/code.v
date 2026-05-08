// Step 1: Define the module and parameters
module highpass_fir #(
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

// Step 2: Implement the coefficient storage
reg [DATA_W+GAIN_W-1:0] COEFFS [TAP_CNT-1:0];

// Step 3: Implement the shift register
reg [DATA_W-1:0] shift_reg [TAP_CNT-1:0];

// Step 4: Implement the MAC (Multiply-Accumulate) unit
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W+GAIN_W-1:0] mac_acc;
reg [DATA_W-1:0] data_out_shifted;

// Step 5: Implement the saturation and rounding logic
reg [DATA_W+GAIN_W-1:0] sat_out;

// Step 6: Implement the DC-blocking mode (optional)
reg dc_block_mode;
reg [DATA_W+GAIN_W-1:0] dc_block_coeff [TAP_CNT-1:0];

// Implementation of Step 6: Initialize DC-blocking coefficients
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        dc_block_coeff[i] = (i == 0) ? 1 : 0; // Initialize DC-blocking coefficients
    end
end

// Step 7: Implement the dynamic reconfiguration feature (optional)
reg reconfig_mode;
reg [DATA_W+GAIN_W-1:0] reconfig_coeff [TAP_CNT-1:0];

// Implementation of Step 7: Initialize reconfiguration coefficients
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        reconfig_coeff[i] = (i == TAP_CNT/2) ? 1 : 0; // Initialize reconfiguration coefficients
    end
end

// Step 8: Implement the test-pulse injection port (optional)
reg test_pulse_mode;
reg [DATA_W-1:0] test_pulse_data;

// Implementation of Step 8: Initialize test pulse data
initial begin
    test_pulse_data = 'd1; // Initialize test pulse data
end

// Step 9: Implement the output logic
reg valid_out_reg;

// Implementation of Step 2: Initialize the coefficient storage
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = (i == TAP_CNT/2) ? 1 : 0; // Initialize coefficients
    end
end

// Implementation of Step 3: Shift register logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 'd0; // Reset shift register
        end
    end else if (valid_in) begin
        shift_reg[0] <= data_in; // Load new data into shift register
        for (int i = 1; i < TAP_CNT; i++) begin
            shift_reg[i] <= shift_reg[i-1]; // Shift data through register
        end
    end else if (test_pulse_mode) begin
        shift_reg[0] <= test_pulse_data; // Load test pulse data into shift register
        for (int i = 1; i < TAP_CNT; i++) begin
            shift_reg[i] <= shift_reg[i-1]; // Shift data through register
        end
    end
end

// Implementation of Step 4: MAC (Multiply-Accumulate) unit logic
always @(posedge clk) begin
    mac_acc <= 'd0; // Reset accumulator
    for (int i = 0; i < TAP_CNT; i++) begin
        mac_acc <= mac_acc + (shift_reg[i] * COEFFS[i]); // Perform convolution
    end
    mac_out <= mac_acc; // Store result in mac_out
end

// Implementation of Step 5: Saturation and rounding logic
always @(posedge clk) begin
    if (mac_out > (1 << (DATA_W+GAIN_W-1))) begin
        sat_out <= (1 << (DATA_W+GAIN_W-1)) - 1; // Saturate at maximum value
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        sat_out <= -(1 << (DATA_W+GAIN_W-1)) + 1; // Saturate at minimum value
    end else begin
        sat_out <= mac_out; // No saturation
    end
end

// Implementation of Step 6: DC-blocking mode (optional) logic
always @(posedge clk) begin
    if (dc_block_mode) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= dc_block_coeff[i]; // Update coefficients for DC-blocking
        end
        sat_out <= sat_out - dc_block_coeff[TAP_CNT/2]; // Subtract DC component
    end
end

// Implementation of Step 7: Dynamic reconfiguration feature (optional) logic
always @(posedge clk) begin
    if (reconfig_mode) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= reconfig_coeff[i]; // Update coefficients for reconfiguration
        end
        sat_out <= sat_out + reconfig_coeff[TAP_CNT/2]; // Add reconfigured coefficient
    end
end

// Implementation of Step 8: Test-pulse injection port (optional) logic
always @(posedge clk) begin
    if (test_pulse_mode) begin
        test_pulse_data <= 'd0; // Reset test pulse data
    end
end

// Implementation of Step 9: Output logic
always @(posedge clk) begin
    valid_out_reg <= valid_in; // Propagate valid signal
    data_out_shifted <= sat_out; // Shift output data
    data_out <= data_out_shifted; // Assign output data
    valid_out <= valid_out_reg; // Assign valid output
    // Fix: Use $display instead of $fwrite to print output values
    // $display("Output: %d", data_out);
end

// Implementation of Step 10: Test and verify the design
// This step will be implemented in a separate testbench module

endmodule