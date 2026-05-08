// Step 1: Define the module and parameters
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
    output     [DATA_W+GAIN_W-1:0] data_out,
    // Step 7: Implement the coefficient reload port with handshake (optional)
    input                       coeff_reload,
    input      [DATA_W-1:0]     coeff_in,
    output                      coeff_reload_ack,
    // Step 8: Implement the clock-enable input for power gating (optional)
    input                       clk_enable
);

// Step 2: Implement the shift-register tap chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0];
integer i;
always @(posedge clk) begin
    // Step 2: Implement the shift-register tap chain
    if (rst) begin
        for (i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 0;
        end
    end else if (valid_in && clk_enable) begin
        for (i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in; // Fix: Update tap_chain[0] with data_in
    end
end

// Step 3: Implement the parallel MAC (Multiply-Accumulate) unit
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W-1:0] coefficients [TAP_CNT-1:0];
always @(posedge clk) begin
    // Step 3: Implement the parallel MAC (Multiply-Accumulate) unit
    if (rst) begin
        mac_out <= 0;
    end else begin
        mac_out <= 0;
        for (i = 0; i < TAP_CNT; i++) begin
            mac_out <= mac_out + (tap_chain[i] * coefficients[i]);
        end
    end
end

// Step 4: Implement the coefficient storage and loading
// For simplicity, we will use a ROM to store the coefficients
reg [DATA_W-1:0] coefficients_rom [TAP_CNT-1:0];
reg [DATA_W-1:0] coefficients_ram [TAP_CNT-1:0];
reg [DATA_W-1:0] coefficients_temp [TAP_CNT-1:0];
always @(posedge clk) begin
    // Step 4: Implement the coefficient storage and loading
    if (rst) begin
        for (i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficients_rom[i];
        end
    end else if (coeff_reload) begin
        // Step 7: Implement the coefficient reload port with handshake (optional)
        coefficients_ram[coeff_in] <= coeff_in;
        coeff_reload_ack <= 1'b1; // Set coeff_reload_ack to 1 when coefficient reload is complete
        for (i = 0; i < TAP_CNT; i++) begin
            coefficients_temp[i] <= coefficients_ram[i];
        end
    end else begin
        for (i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficients_temp[i];
        end
    end
end

// Step 5: Implement the saturation and rounding logic
reg [DATA_W+GAIN_W-1:0] saturated_out;
always @(posedge clk) begin
    // Step 5: Implement the saturation and rounding logic
    if (rst) begin
        saturated_out <= 0;
    end else begin
        if (mac_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
            saturated_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
            saturated_out <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            saturated_out <= mac_out;
        end
    end
end

// Step 6: Implement the decimation mode (optional)
// For simplicity, we will implement a decimation mode that downsamples the output by 2
reg [1:0] decimation_counter;
reg [DATA_W+GAIN_W-1:0] decimated_out;
always @(posedge clk) begin
    // Step 6: Implement the decimation mode (optional)
    if (rst) begin
        decimation_counter <= 0;
        decimated_out <= 0;
    end else if (valid_in && clk_enable) begin
        decimation_counter <= decimation_counter + 1;
        if (decimation_counter == 2) begin
            decimated_out <= saturated_out;
            decimation_counter <= 0;
        end
    end
end

// Step 8: Implement the clock-enable input for power gating (optional)
// Already implemented above

// Step 9: Implement the output logic
always @(posedge clk) begin
    // Step 9: Implement the output logic
    if (rst) begin
        valid_out <= 0;
        data_out <= 0;
    end else if (valid_in && clk_enable) begin
        valid_out <= 1;
        data_out <= decimated_out;
    end else begin
        valid_out <= 0;
        data_out <= 0;
    end
end

// Initialize coefficients_rom
initial begin
    // For simplicity, we will use a simple low-pass filter coefficient set
    for (i = 0; i < TAP_CNT; i++) begin
        coefficients_rom[i] <= (i < TAP_CNT/2) ? (1 << (DATA_W-1)) : 0;
    end
end

// Fix: Add a default value to coeff_reload_ack
always @(posedge clk) begin
    if (rst) begin
        coeff_reload_ack <= 0;
    end else if (coeff_reload) begin
        coeff_reload_ack <= 1'b1;
    end else begin
        coeff_reload_ack <= 0;
    end
end

// Additional Fix: Add a default value to valid_out and data_out
always @(posedge clk) begin
    if (rst) begin
        valid_out <= 0;
        data_out <= 0;
    end
end

endmodule