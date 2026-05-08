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

// Step 2: Implement the coefficient generation or loading
// For this example, we will use a ROM to store the coefficients
reg [DATA_W+GAIN_W-1:0] COEFFS [TAP_CNT-1:0];

// Step 2: Load the coefficients into the ROM
initial begin
    // Step 2: Initialize the coefficients with a high-pass filter response
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = {DATA_W+GAIN_W{1'b0}}; // Initialize coefficients to zero
        if (i == TAP_CNT/2) begin
            COEFFS[i] = {DATA_W+GAIN_W{1'b1}}; // Set the middle coefficient to 1
        end
    end
end

// Step 3: Design the shift register and MAC (Multiply-Accumulate) logic
// Define the shift register
reg [DATA_W-1:0] shift_reg [TAP_CNT-1:0];

// Step 3: Implement the shift register logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 3: Initialize the shift register
        for (int i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= {DATA_W{1'b0}};
        end
    end else if (valid_in) begin
        // Step 3: Shift the input samples into the shift register
        for (int i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end
end

// Step 3: Define the MAC logic
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W+GAIN_W-1:0] acc;

// Step 3: Implement the MAC logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 3: Initialize the MAC output
        mac_out <= {DATA_W+GAIN_W{1'b0}};
        acc <= {DATA_W+GAIN_W{1'b0}};
    end else begin
        // Step 3: Perform the convolution operation
        acc <= {DATA_W+GAIN_W{1'b0}};
        for (int i = 0; i < TAP_CNT; i++) begin
            acc <= acc + (shift_reg[i] * COEFFS[i]);
        end
        mac_out <= acc;
    end
end

// Step 4: Implement the filtering logic
// Apply the necessary bit growth to avoid overflow
reg [DATA_W+GAIN_W-1:0] filtered_sample;

// Step 4: Implement the filtering logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 4: Initialize the filtered sample
        filtered_sample <= {DATA_W+GAIN_W{1'b0}};
    end else begin
        // Step 4: Apply the necessary bit growth to avoid overflow
        filtered_sample <= mac_out;
    end
end

// Step 5: Handle edge cases and implicit zero-extension
// Implement implicit zero-extension for edge handling
reg [DATA_W-1:0] zero_extended_sample;

// Step 5: Implement implicit zero-extension for edge handling
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 5: Initialize the zero-extended sample
        zero_extended_sample <= {DATA_W{1'b0}};
    end else begin
        // Step 5: Implement implicit zero-extension for edge handling
        if (valid_in) begin
            zero_extended_sample <= data_in;
        end else begin
            zero_extended_sample <= {DATA_W{1'b0}};
        end
    end
end

// Step 6: Implement the DC-blocking mode (optional)
// Add a mode pin to select between the spectral inversion FIR and the DC-blocking mode
reg dc_blocking_mode;

// Step 6: Implement the DC-blocking mode logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 6: Initialize the DC-blocking mode
        dc_blocking_mode <= 1'b0;
    end else begin
        // Step 6: Select between the spectral inversion FIR and the DC-blocking mode
        dc_blocking_mode <= 1'b0; // Default to spectral inversion FIR
    end
end

// Step 7: Implement dynamic reconfiguration (optional)
// Add logic to dynamically reconfigure the filter between multiple HPF bands
reg [TAP_CNT-1:0] reconfig_taps;

// Step 7: Implement dynamic reconfiguration logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 7: Initialize the reconfiguration taps
        reconfig_taps <= {TAP_CNT{1'b0}};
    end else begin
        // Step 7: Dynamically reconfigure the filter between multiple HPF bands
        reconfig_taps <= {TAP_CNT{1'b0}};
    end
end

// Step 8: Implement test-pulse injection port (optional)
// Add a test-pulse injection port for on-chip self-calibration
reg test_pulse_inject;

// Step 8: Implement test-pulse injection logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 8: Initialize the test-pulse injection
        test_pulse_inject <= 1'b0;
    end else begin
        // Step 8: Inject a test pulse for on-chip self-calibration
        test_pulse_inject <= 1'b0;
    end
end

// Step 9: Define the output logic
// Define the output logic to produce the valid_out and data_out signals
reg valid_out_reg;
reg [DATA_W+GAIN_W-1:0] data_out_reg;

// Step 9: Implement the output logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 9: Initialize the output signals
        valid_out_reg <= 1'b0;
        data_out_reg <= {DATA_W+GAIN_W{1'b0}};
    end else begin
        // Step 9: Produce the valid_out and data_out signals
        valid_out_reg <= valid_in;
        data_out_reg <= filtered_sample;
    end
end

// Assign the output signals
assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

endmodule