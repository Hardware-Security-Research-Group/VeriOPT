// Step 1: Define the module and its parameters
module lowpass_fir #(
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

// Step 2: Implement the shift-register tap chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0];
integer i;
always @(posedge clk) begin
    // Implement the shift-register chain
    if (rst) begin
        // Step 2a: Reset the tap chain
        for (i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 0;
        end
    end else if (valid_in) begin
        // Step 2b: Shift the tap chain
        for (i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end else begin
        // Step 2c: Do not update the tap chain when valid_in is not asserted
        for (i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= tap_chain[i];
        end
    end
end

// Step 3: Implement the parallel MAC
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W+GAIN_W-1:0] coefficients [TAP_CNT-1:0]; // Fix: Changed wire to reg
always @(posedge clk) begin
    // Implement the parallel MAC unit
    mac_out <= 0;
    for (i = 0; i < TAP_CNT; i++) begin
        // Step 3a: Perform the MAC operation using the symmetric tap engine
        mac_out <= mac_out + (tap_chain[i] * coefficients[i]);
    end
end

// Step 4: Implement the symmetric tap engine
reg [DATA_W+GAIN_W-1:0] symmetric_tap_out;
always @(posedge clk) begin
    // Implement the symmetric tap engine
    symmetric_tap_out <= 0;
    for (i = 0; i < TAP_CNT/2; i++) begin
        // Step 4a: Perform the symmetric tap operation
        symmetric_tap_out <= symmetric_tap_out + (tap_chain[i] * coefficients[TAP_CNT-1-i]);
    end
    if (TAP_CNT % 2 == 1) begin
        // Step 4b: Handle the middle tap when TAP_CNT is odd
        symmetric_tap_out <= symmetric_tap_out + (tap_chain[TAP_CNT/2] * coefficients[TAP_CNT/2]);
    end
end

// Step 5: Implement the output path
reg valid_out_reg;
always @(posedge clk) begin
    // Implement the output path
    if (rst) begin
        // Step 5a: Reset the output valid signal
        valid_out_reg <= 0;
    end else if (valid_in) begin
        // Step 5b: Set the output valid signal when the tap chain is full and decimation mode is not active
        if (tap_chain[TAP_CNT-1] != 0 && !decimation_mode) begin
            valid_out_reg <= 1;
        end else begin
            valid_out_reg <= 0;
        end
    end
end
assign valid_out = valid_out_reg;

// Step 6: Implement the coefficient storage
reg [DATA_W+GAIN_W-1:0] coefficients_rom [TAP_CNT-1:0];
input [DATA_W+GAIN_W-1:0] coefficient_in;
input coefficient_load;
input [3:0] coefficient_address; // Fix: Added coefficient address input
always @(posedge clk) begin
    // Implement the coefficient storage
    if (coefficient_load) begin
        // Step 6a: Load the coefficients
        coefficients_rom[coefficient_address] <= coefficient_in;
    end
end
initial begin
    // Fix: Initialize coefficients to avoid uninitialized values
    for (i = 0; i < TAP_CNT; i++) begin
        coefficients[i] = 0;
    end
end
always @(*) begin
    // Fix: Assign coefficients from ROM to reg array
    for (i = 0; i < TAP_CNT; i++) begin
        coefficients[i] = coefficients_rom[i];
    end
end

// Step 7: Implement the edge handling
always @(posedge clk) begin
    // Implement implicit zero-extension beyond data boundaries
    if (tap_chain[TAP_CNT-1] == 0) begin
        // Step 7a: Fill the tap chain with zeros when the input data is not available
        for (i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 0;
        end
    end
end

// Step 8: Implement the saturation/rounding
reg [DATA_W+GAIN_W-1:0] saturated_out;
input saturation_mode;
input rounding_mode; // Fix: Added rounding mode input
always @(posedge clk) begin
    // Implement optional saturation/rounding on the output path
    if (saturation_mode) begin
        // Step 8a: Perform saturation
        if (symmetric_tap_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
            saturated_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        end else if (symmetric_tap_out < -(1 << (DATA_W+GAIN_W-1))) begin
            saturated_out <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            saturated_out <= symmetric_tap_out;
        end
    end else if (rounding_mode) begin
        // Step 8b: Perform rounding
        saturated_out <= symmetric_tap_out + (1 << (DATA_W+GAIN_W-2));
    end else begin
        saturated_out <= symmetric_tap_out;
    end
end

// Step 9: Implement the run-time decimation mode (optional)
reg [DATA_W+GAIN_W-1:0] decimated_out;
input decimation_mode; // Fix: Added decimation mode input
input [1:0] decimation_ratio; // Fix: Added decimation ratio input
always @(posedge clk) begin
    // Implement the run-time decimation mode
    if (valid_in && decimation_mode) begin
        // Step 9a: Decimate the output
        if (decimation_ratio == 2) begin
            decimated_out <= saturated_out >> 1;
        end else if (decimation_ratio == 3) begin
            decimated_out <= saturated_out >> 2;
        end else begin
            decimated_out <= saturated_out;
        end
    end else begin
        decimated_out <= saturated_out;
    end
end

// Step 10: Implement the coefficient reload port with handshake (optional)
reg coefficient_reload_done;
output reg coefficient_reload_ack; // Fix: Added coefficient reload acknowledge output
always @(posedge clk) begin
    // Implement the coefficient reload port with handshake
    if (coefficient_load) begin
        // Step 10a: Reload the coefficients
        coefficient_reload_done <= 1;
        coefficient_reload_ack <= 1;
    end else begin
        coefficient_reload_done <= 0;
        coefficient_reload_ack <= 0;
    end
end

// Step 11: Implement the clock-enable input for power gating (optional)
input clock_enable;
reg clock_enabled; // Fix: Added clock enabled reg
always @(posedge clk) begin
    // Implement the clock-enable input for power gating
    if (clock_enable) begin
        // Step 11a: Enable the clock
        clock_enabled <= 1;
    end else begin
        // Step 11b: Disable the clock
        clock_enabled <= 0;
    end
end

assign data_out = decimated_out;

endmodule