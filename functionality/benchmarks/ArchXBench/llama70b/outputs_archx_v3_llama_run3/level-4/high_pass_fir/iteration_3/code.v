// Step 1: Define the module parameters and inputs/outputs
module highpass_fir #(
    parameter DATA_W  = 16,  // Bit width of input sample
    parameter TAP_CNT = 31,  // Odd number of FIR taps (15–127)
    parameter GAIN_W  = 4    // Bit growth to avoid overflow
) (
    input                       clk,         // Clock signal
    input                       rst,         // Synchronous reset (active-high)
    input                       valid_in,    // Input-sample valid
    input      [DATA_W-1:0]     data_in,     // Serial input sample stream
    output                      valid_out,   // Output-sample valid
    output     [DATA_W+GAIN_W-1:0] data_out  // Filtered sample (extended width)
);

// Step 2: Implement the coefficient storage
reg [DATA_W+GAIN_W-1:0] COEFFS[TAP_CNT];  // High-pass FIR coefficients
initial begin
    // Initialize coefficients (spectral inversion)
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = (i == TAP_CNT/2) ? -(1 << (DATA_W+GAIN_W-1)) : (1 << (DATA_W+GAIN_W-1));
    end
end

// Step 3: Design the shift-register
reg [DATA_W-1:0] shift_reg[TAP_CNT];  // Shift-register to store input samples

// Step 4: Implement the MAC (Multiply-Accumulate) logic
reg [DATA_W+GAIN_W-1:0] mac_out;  // MAC output
always @(posedge clk) begin
    // Implement MAC logic
    if (rst) begin
        mac_out <= 0;
    end else if (valid_in) begin
        mac_out <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            mac_out <= mac_out + (shift_reg[i] * COEFFS[i]);
        end
    end
end

// Step 5: Implement the saturation and rounding logic
reg [DATA_W+GAIN_W-1:0] saturated_out;  // Saturated output
always @(posedge clk) begin
    // Implement saturation and rounding logic
    if (rst) begin
        saturated_out <= 0;
    end else if (valid_in) begin
        if (mac_out >= (1 << (DATA_W+GAIN_W-1))) begin
            saturated_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
            saturated_out <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            saturated_out <= mac_out;
        end
    end
end

// Step 6: Implement the DC-blocking mode (optional)
// Implement DC-blocking mode
reg dc_block_mode;  // DC-blocking mode enable
reg [DATA_W+GAIN_W-1:0] dc_block_out;  // DC-blocking mode output
always @(posedge clk) begin
    // Implement DC-blocking mode logic
    if (rst) begin
        dc_block_mode <= 0;
        dc_block_out <= 0;
    end else if (valid_in) begin
        if (dc_block_mode) begin
            dc_block_out <= saturated_out - (saturated_out >> (DATA_W+GAIN_W-1));
        end else begin
            dc_block_out <= saturated_out;
        end
    end
end

// Step 7: Implement the dynamic reconfiguration (optional)
// Implement dynamic reconfiguration
reg reconfig_mode;  // Dynamic reconfiguration mode enable
reg [DATA_W+GAIN_W-1:0] reconfig_out;  // Dynamic reconfiguration output
always @(posedge clk) begin
    // Implement dynamic reconfiguration logic
    if (rst) begin
        reconfig_mode <= 0;
        reconfig_out <= 0;
    end else if (valid_in) begin
        if (reconfig_mode) begin
            // Update coefficients based on new configuration
            for (int i = 0; i < TAP_CNT; i++) begin
                COEFFS[i] <= COEFFS[i] + (1 << (DATA_W+GAIN_W-1));
            end
            reconfig_out <= saturated_out;
        end else begin
            reconfig_out <= saturated_out;
        end
    end
end

// Step 8: Implement the test-pulse injection port (optional)
// Implement test-pulse injection port
reg test_pulse_inject;  // Test-pulse injection enable
reg [DATA_W+GAIN_W-1:0] test_pulse_out;  // Test-pulse injection output
always @(posedge clk) begin
    // Implement test-pulse injection logic
    if (rst) begin
        test_pulse_inject <= 0;
        test_pulse_out <= 0;
    end else if (valid_in) begin
        if (test_pulse_inject) begin
            test_pulse_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        end else begin
            test_pulse_out <= 0;
        end
    end
end

// Step 9: Implement the output logic
always @(posedge clk) begin
    // Implement output logic
    if (rst) begin
        valid_out <= 0;
        data_out <= 0;
    end else if (valid_in) begin
        valid_out <= 1; // Set valid_out to 1 when valid_in is 1
        if (dc_block_mode) begin
            data_out <= dc_block_out; // Assign dc_block_out to data_out when dc_block_mode is 1
        end else if (reconfig_mode) begin
            data_out <= reconfig_out; // Assign reconfig_out to data_out when reconfig_mode is 1
        end else if (test_pulse_inject) begin
            data_out <= test_pulse_out; // Assign test_pulse_out to data_out when test_pulse_inject is 1
        end else begin
            data_out <= saturated_out; // Assign saturated_out to data_out otherwise
        end
    end
end

// Shift-register update logic
always @(posedge clk) begin
    // Update shift-register
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 0;
        end
    end else if (valid_in) begin
        for (int i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end
end

// Fix: Initialize dc_block_mode, reconfig_mode, and test_pulse_inject
initial begin
    dc_block_mode <= 0;
    reconfig_mode <= 0;
    test_pulse_inject <= 0;
end

// Fix: Add checks for overflow and underflow in MAC logic
always @(posedge clk) begin
    if (rst) begin
        mac_out <= 0;
    end else if (valid_in) begin
        mac_out <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            mac_out <= mac_out + (shift_reg[i] * COEFFS[i]);
            // Check for overflow and underflow
            if (mac_out >= (1 << (DATA_W+GAIN_W-1))) begin
                mac_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
            end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
                mac_out <= -(1 << (DATA_W+GAIN_W-1));
            end
        end
    end
end

// Fix: Update COEFFS array correctly in dynamic reconfiguration mode
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= 0;
        end
    end else if (reconfig_mode) begin
        // Update coefficients based on new configuration
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= COEFFS[i] + (1 << (DATA_W+GAIN_W-1));
        end
    end
end

endmodule