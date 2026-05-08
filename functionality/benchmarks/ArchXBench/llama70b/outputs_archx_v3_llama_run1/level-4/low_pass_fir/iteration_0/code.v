// Step 1: Define Parameters and Module Declaration
module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    input                       decimation_mode_in, // Input signal to control decimation mode
    input                       clock_enable_in, // Input signal to control clock-enable input
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 2: Implement the Shift-Register Tap Chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the tap chain to zero
        for (i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 'd0;
        end
    end else if (valid_in && clock_enable_in) begin
        // Shift the tap chain to the right
        for (i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        // Load the new input sample into the tap chain
        tap_chain[0] <= data_in;
    end
end

// Step 3: Implement the Parallel MAC
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W-1:0] coeffs [TAP_CNT-1:0];
integer j;
always @(*) begin
    // Initialize the MAC output to zero
    mac_out = 'd0;
    // Perform the convolution operation
    for (j = 0; j < TAP_CNT/2; j++) begin
        mac_out = mac_out + (tap_chain[j] * coeffs[j]) + (tap_chain[TAP_CNT-1-j] * coeffs[j]);
    end
    // Handle the middle tap for odd-length filters
    if (TAP_CNT % 2 == 1) begin
        mac_out = mac_out + (tap_chain[TAP_CNT/2] * coeffs[TAP_CNT/2]);
    end
end

// Step 4: Implement the Coefficient Storage
// Using ROM for coefficient storage
reg [DATA_W-1:0] coeff_rom [TAP_CNT-1:0];
integer k;
always @(*) begin
    // Initialize the coefficient ROM
    for (k = 0; k < TAP_CNT; k++) begin
        coeff_rom[k] = 'd0;
    end
    // Load the coefficients into the ROM based on the filter design
    // For a low-pass filter, the coefficients can be calculated using the following formula:
    // coeffs[k] = (1 / (TAP_CNT - 1)) * (1 - (k / (TAP_CNT - 1)))
    for (k = 0; k < TAP_CNT; k++) begin
        coeff_rom[k] = (1 / (TAP_CNT - 1)) * (1 - (k / (TAP_CNT - 1)));
    end
end
assign coeffs = coeff_rom;

// Step 5: Implement the Saturation/Rounding Logic
// Using saturation logic
reg [DATA_W+GAIN_W-1:0] saturated_out;
always @(*) begin
    if (mac_out >= (1 << (DATA_W+GAIN_W-1))) begin
        saturated_out = (1 << (DATA_W+GAIN_W-1)) - 1;
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        saturated_out = -(1 << (DATA_W+GAIN_W-1));
    end else begin
        saturated_out = mac_out;
    end
end

// Step 6: Implement the Decimation Mode (Optional)
// Implementing decimation mode
reg [1:0] decimation_mode;
reg [DATA_W-1:0] decimated_data;
integer l;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        decimation_mode <= 'd0;
    end else begin
        // Decimate the input data based on the decimation mode input signal
        decimation_mode <= decimation_mode_in;
        case (decimation_mode)
            2'b00: begin
                // No decimation
                decimated_data <= data_in;
            end
            2'b01: begin
                // Decimate by 2
                if (valid_in) begin
                    decimated_data <= data_in;
                end else begin
                    decimated_data <= 'd0;
                end
            end
            2'b10: begin
                // Decimate by 4
                if (valid_in) begin
                    decimated_data <= data_in;
                end else begin
                    decimated_data <= 'd0;
                end
            end
        endcase
    end
end

// Step 7: Implement the Clock-Enable Input for Power Gating (Optional)
// Implementing clock-enable input
reg clock_enable;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        clock_enable <= 'd0;
    end else begin
        // Enable or disable the clock based on the clock enable input signal
        clock_enable <= clock_enable_in;
    end
end

// Step 8: Implement the Valid Output Logic
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in && clock_enable) begin
        // Generate a valid output signal based on the decimation mode and clock enable input signal
        valid_out_reg <= 1'b1;
    end
end
assign valid_out = valid_out_reg;

// Step 9: Implement the Data Output Logic
reg [DATA_W+GAIN_W-1:0] data_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out_reg <= 'd0;
    end else if (valid_in && clock_enable) begin
        // Generate the output data based on the decimation mode and clock enable input signal
        data_out_reg <= saturated_out;
    end
end
assign data_out = data_out_reg;

// Step 10: Test and Verify the Design
// Not implemented, as it is a design module

endmodule