// Define the lowpass_fir module
module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    input                       reload_coefficients,
    input      [DATA_W-1:0]     new_coefficients [TAP_CNT-1:0],
    input                       decimate,
    input                       clock_enable,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 1: Define the coefficient storage
// Using a RAM to store the coefficients
reg [DATA_W-1:0] coefficients [TAP_CNT-1:0];

// Step 2: Initialize the coefficients
initial begin
    // Example coefficients for a low-pass filter
    coefficients[0] = 16'd1;
    coefficients[1] = 16'd2;
    coefficients[2] = 16'd3;
    coefficients[3] = 16'd2;
    coefficients[4] = 16'd1;
    for (int i = 5; i < TAP_CNT; i++) begin
        coefficients[i] = 16'd0;
    end
end

// Step 3: Implement the reload mechanism for the coefficients
always @(posedge clk) begin
    if (reload_coefficients) begin
        // Reload the coefficients from the new_coefficients array
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= new_coefficients[i];
        end
    end
end

// Step 4: Implement the shift-register tap chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0];

// Step 5: Implement the logic to shift the tap chain only when the input data is valid
always @(posedge clk) begin
    if (valid_in) begin
        // Shift the tap chain
        for (int i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end
end

// Step 6: Implement the parallel MAC unit
reg [DATA_W+GAIN_W-1:0] mac_out;

// Step 7: Implement the symmetric MAC unit
always @(posedge clk) begin
    mac_out <= 0;
    for (int i = 0; i < TAP_CNT/2; i++) begin
        // Compute the product of the input data with the first half of the coefficients
        mac_out <= mac_out + tap_chain[i] * coefficients[i];
        // Compute the product of the input data with the second half of the coefficients
        mac_out <= mac_out + tap_chain[TAP_CNT-1-i] * coefficients[TAP_CNT-1-i];
    end
    // If the number of taps is odd, add the middle tap
    if (TAP_CNT % 2 == 1) begin
        mac_out <= mac_out + tap_chain[TAP_CNT/2] * coefficients[TAP_CNT/2];
    end
end

// Step 8: Implement the output saturation/rounding logic
reg [DATA_W+GAIN_W-1:0] output;

// Step 9: Implement the saturation logic
always @(posedge clk) begin
    if (mac_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
        output <= (1 << (DATA_W+GAIN_W-1)) - 1;
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        output <= -(1 << (DATA_W+GAIN_W-1));
    end else begin
        output <= mac_out;
    end
end

// Step 10: Implement the rounding logic
reg round_output;
always @(posedge clk) begin
    if (decimate) begin
        // Round the output to the nearest integer
        round_output <= output + (1 << (GAIN_W-1));
    end else begin
        round_output <= output;
    end
end

// Step 11: Implement the run-time decimation mode
reg [DATA_W+GAIN_W-1:0] decimated_output;

// Step 12: Implement the logic to decimate the output
always @(posedge clk) begin
    if (decimate) begin
        // Decimate the output by 2
        decimated_output <= round_output >> 1;
    end else begin
        decimated_output <= round_output;
    end
end

// Step 13: Implement the clock-enable input for power gating
reg clock_enabled_output;

// Step 14: Implement the logic to enable or disable the clock
always @(posedge clk) begin
    if (clock_enable) begin
        clock_enabled_output <= decimated_output;
    end else begin
        clock_enabled_output <= 0;
    end
end

assign valid_out = valid_in;
assign data_out = clock_enabled_output;

endmodule

// Helper module for the symmetric MAC unit
module symmetric_mac_unit #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input      [DATA_W-1:0]     data_in,
    input      [DATA_W-1:0]     coefficients [TAP_CNT-1:0],
    output     [DATA_W+GAIN_W-1:0] mac_out
);

reg [DATA_W+GAIN_W-1:0] mac_out_reg;

always @(posedge clk) begin
    mac_out_reg <= 0;
    for (int i = 0; i < TAP_CNT/2; i++) begin
        mac_out_reg <= mac_out_reg + data_in * coefficients[i];
        mac_out_reg <= mac_out_reg + data_in * coefficients[TAP_CNT-1-i];
    end
    if (TAP_CNT % 2 == 1) begin
        mac_out_reg <= mac_out_reg + data_in * coefficients[TAP_CNT/2];
    end
end

assign mac_out = mac_out_reg;

endmodule