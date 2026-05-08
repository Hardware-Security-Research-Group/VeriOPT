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
    output     [DATA_W+GAIN_W-1:0] data_out,
    input                       dc_block_enable,
    input                       reconfig_enable,
    input                       test_pulse_enable,
    input                       reset_mac_enable,
    input                       reset_pipeline_enable,
    input       [DATA_W+GAIN_W-1:0] saturation_value
);

// Step 2: Implement the coefficient storage
reg [DATA_W+GAIN_W-1:0] COEFFS[TAP_CNT];
integer i;
initial begin
    for (i = 0; i < TAP_CNT; i++) begin
        // Initialize coefficients with actual values (replace with calculated coefficients)
        COEFFS[i] = i % 2 == 0 ? 1 : -1;
    end
end

// Step 3: Design the shift-register
reg [DATA_W-1:0] shift_reg[TAP_CNT];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 4: Reset the shift-register
        for (i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 0;
        end
    end else if (valid_in) begin
        // Step 5: Shift the input samples into the shift-register
        for (i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end
end

// Step 6: Implement the MAC (Multiply-Accumulate) unit
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W+GAIN_W-1:0] mac_reg[TAP_CNT-1];
always @(posedge clk) begin
    // Step 7: Perform the convolution operation
    mac_out <= 0;
    for (i = 0; i < TAP_CNT; i++) begin
        mac_out <= mac_out + shift_reg[i] * COEFFS[i];
    end
    // Step 8: Pipeline the MAC operation
    for (i = TAP_CNT-2; i > 0; i--) begin
        mac_reg[i] <= mac_reg[i-1];
    end
    mac_reg[0] <= mac_out;
end

// Step 9: Implement the pipeline
reg [DATA_W+GAIN_W-1:0] pipeline_reg[TAP_CNT-1];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 10: Reset the pipeline
        for (i = 0; i < TAP_CNT-1; i++) begin
            pipeline_reg[i] <= 0;
        end
    end else begin
        // Step 11: Shift the MAC output into the pipeline
        for (i = TAP_CNT-2; i > 0; i--) begin
            pipeline_reg[i] <= pipeline_reg[i-1];
        end
        pipeline_reg[0] <= mac_reg[TAP_CNT-2];
    end
end

// Step 12: Implement the output logic
assign valid_out = valid_in && (pipeline_reg[TAP_CNT-2] != 0);
reg [DATA_W+GAIN_W-1:0] output_data;
always @(posedge clk) begin
    // Step 13: Check if DC-blocking mode is enabled
    if (dc_block_enable) begin
        // Step 14: Perform DC-blocking
        output_data <= pipeline_reg[TAP_CNT-2] - (COEFFS[0] * shift_reg[0]);
    end else begin
        output_data <= pipeline_reg[TAP_CNT-2];
    end
end
assign data_out = output_data;

// Step 15: Implement the dynamic reconfiguration (optional)
reg [DATA_W+GAIN_W-1:0] reconfig_data;
always @(posedge clk) begin
    // Step 16: Check if reconfiguration is enabled
    if (reconfig_enable) begin
        // Step 17: Perform reconfiguration
        for (i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= COEFFS[i] + 1;
        end
    end
end

// Step 18: Implement the test-pulse injection port (optional)
reg [DATA_W-1:0] test_pulse_data;
always @(posedge clk) begin
    // Step 19: Check if test pulse is enabled
    if (test_pulse_enable) begin
        // Step 20: Inject test pulse
        test_pulse_data <= 1;
    end else begin
        test_pulse_data <= data_in;
    end
end

// Step 21: Handle overflow or saturation of the MAC output
reg [DATA_W+GAIN_W-1:0] sat_out;
always @(posedge clk) begin
    // Step 22: Check for overflow or saturation
    if (mac_out > (1 << (DATA_W+GAIN_W-1))) begin
        sat_out <= saturation_value;
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        sat_out <= -saturation_value;
    end else begin
        sat_out <= mac_out;
    end
end

// Step 23: Handle the case where the input is not valid
reg [DATA_W+GAIN_W-1:0] invalid_out;
always @(posedge clk) begin
    // Step 24: Check if input is not valid
    if (!valid_in) begin
        invalid_out <= 0;
    end else begin
        invalid_out <= output_data;
    end
end

// Step 25: Add a reset signal for the MAC unit and the pipeline
reg reset_mac_reg;
reg reset_pipeline_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        reset_mac_reg <= 1;
        reset_pipeline_reg <= 1;
    end else begin
        reset_mac_reg <= reset_mac_enable;
        reset_pipeline_reg <= reset_pipeline_enable;
    end
end

endmodule