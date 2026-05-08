// Step 1: Define the module and its parameters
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

// Step 3: Design the shift register
reg [DATA_W-1:0] shift_reg [TAP_CNT-1:0];

// Step 4: Implement the MAC (Multiply-Accumulate) unit
reg [DATA_W+GAIN_W-1:0] mac_out;

// Step 5: Implement the spectral inversion
reg [DATA_W+GAIN_W-1:0] spectral_inv_out;

// Step 6: Implement the DC-blocking mode (optional)
reg dc_blocking_mode;
wire [DATA_W+GAIN_W-1:0] dc_blocking_out;

// Step 7: Implement the dynamic reconfiguration (optional)
reg [1:0] filter_band;
wire [DATA_W+GAIN_W-1:0] filter_band_out;

// Step 8: Implement the test-pulse injection port (optional)
reg test_pulse_enable;
wire [DATA_W+GAIN_W-1:0] test_pulse_out;

// Step 9: Implement the saturation and rounding logic
reg [DATA_W+GAIN_W-1:0] saturation_out;

// Step 10: Implement the output logic
reg valid_out_reg;

// Implementation of Step 1: Define the module and its parameters
// (already done above)

// Implementation of Step 2: Implement the coefficient storage
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize coefficients to zero
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= 'd0;
        end
    end else begin
        // Load coefficients from external source (not implemented)
    end
end

// Implementation of Step 3: Design the shift register
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize shift register to zero
        for (int i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Shift in new data
        for (int i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end
end

// Implementation of Step 4: Implement the MAC (Multiply-Accumulate) unit
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize MAC output to zero
        mac_out <= 'd0;
    end else begin
        // Perform MAC operation
        mac_out <= 'd0;
        for (int i = 0; i < TAP_CNT; i++) begin
            mac_out <= mac_out + (shift_reg[i] * COEFFS[i]);
        end
    end
end

// Implementation of Step 5: Implement the spectral inversion
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize spectral inversion output to zero
        spectral_inv_out <= 'd0;
    end else begin
        // Perform spectral inversion
        spectral_inv_out <= 'd0;
        for (int i = 0; i < TAP_CNT; i++) begin
            spectral_inv_out <= spectral_inv_out + (COEFFS[i] * shift_reg[TAP_CNT-1-i]);
        end
    end
end

// Implementation of Step 6: Implement the DC-blocking mode (optional)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize DC-blocking mode output to zero
        dc_blocking_out <= 'd0;
    end else if (dc_blocking_mode) begin
        // Perform DC-blocking
        dc_blocking_out <= mac_out - (mac_out >> 1);
    end else begin
        dc_blocking_out <= mac_out;
    end
end

// Implementation of Step 7: Implement the dynamic reconfiguration (optional)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize filter band output to zero
        filter_band_out <= 'd0;
    end else begin
        // Perform dynamic reconfiguration
        case (filter_band)
            2'b00: filter_band_out <= mac_out;
            2'b01: filter_band_out <= dc_blocking_out;
            2'b10: filter_band_out <= spectral_inv_out;
            default: filter_band_out <= 'd0;
        endcase
    end
end

// Implementation of Step 8: Implement the test-pulse injection port (optional)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize test pulse output to zero
        test_pulse_out <= 'd0;
    end else if (test_pulse_enable) begin
        // Inject test pulse
        test_pulse_out <= 'd1;
    end else begin
        test_pulse_out <= 'd0;
    end
end

// Implementation of Step 9: Implement the saturation and rounding logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize saturation output to zero
        saturation_out <= 'd0;
    end else begin
        // Perform saturation and rounding
        if (mac_out > (1 << (DATA_W+GAIN_W-1))) begin
            saturation_out <= (1 << (DATA_W+GAIN_W-1));
        end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
            saturation_out <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            saturation_out <= mac_out;
        end
    end
end

// Implementation of Step 10: Implement the output logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize output to zero
        valid_out_reg <= 1'b0;
        data_out <= 'd0;
    end else begin
        // Generate output
        valid_out_reg <= valid_in;
        data_out <= saturation_out;
    end
end

assign valid_out = valid_out_reg;

endmodule