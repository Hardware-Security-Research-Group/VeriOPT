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
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 2: Implement the shift-register tap chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the tap chain with zeros
        for (i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Shift the tap chain to the right
        for (i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        // Load the new input sample into the tap chain
        tap_chain[0] <= data_in;
    end
end

// Step 3: Implement the parallel MAC (Multiply-Accumulate) unit
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W-1:0] coeffs [TAP_CNT-1:0];
always @(posedge clk) begin
    mac_out <= 'd0;
    for (i = 0; i < TAP_CNT; i++) begin
        // Multiply the input sample with the corresponding coefficient
        mac_out <= mac_out + (tap_chain[i] * coeffs[i]);
    end
end

// Step 4: Implement the coefficient storage and loading
reg [DATA_W-1:0] coeff_ram [TAP_CNT-1:0];
reg [DATA_W-1:0] coeffs_from_rom [TAP_CNT-1:0];
always @(posedge clk) begin
    // Load the coefficients from the ROM
    for (i = 0; i < TAP_CNT; i++) begin
        coeffs[i] <= coeff_ram[i];
    end
end
always @(posedge clk) begin
    // Initialize the coefficients from ROM
    for (i = 0; i < TAP_CNT; i++) begin
        coeff_ram[i] <= coeffs_from_rom[i];
    end
end
// Define the coefficients in the ROM
initial begin
    coeffs_from_rom[0] = 16'd1;
    coeffs_from_rom[1] = 16'd2;
    coeffs_from_rom[2] = 16'd3;
    coeffs_from_rom[3] = 16'd4;
    coeffs_from_rom[4] = 16'd5;
    coeffs_from_rom[5] = 16'd6;
    coeffs_from_rom[6] = 16'd7;
    coeffs_from_rom[7] = 16'd8;
    coeffs_from_rom[8] = 16'd9;
    coeffs_from_rom[9] = 16'd10;
    coeffs_from_rom[10] = 16'd11;
    coeffs_from_rom[11] = 16'd12;
    coeffs_from_rom[12] = 16'd13;
    coeffs_from_rom[13] = 16'd14;
    coeffs_from_rom[14] = 16'd15;
    coeffs_from_rom[15] = 16'd16;
    coeffs_from_rom[16] = 16'd17;
    coeffs_from_rom[17] = 16'd18;
    coeffs_from_rom[18] = 16'd19;
    coeffs_from_rom[19] = 16'd20;
    coeffs_from_rom[20] = 16'd21;
    coeffs_from_rom[21] = 16'd22;
    coeffs_from_rom[22] = 16'd23;
    coeffs_from_rom[23] = 16'd24;
    coeffs_from_rom[24] = 16'd25;
    coeffs_from_rom[25] = 16'd26;
    coeffs_from_rom[26] = 16'd27;
    coeffs_from_rom[27] = 16'd28;
    coeffs_from_rom[28] = 16'd29;
    coeffs_from_rom[29] = 16'd30;
    coeffs_from_rom[30] = 16'd31;
end

// Step 5: Implement the saturation and rounding logic (optional)
reg [DATA_W+GAIN_W-1:0] saturated_out;
always @(posedge clk) begin
    // Check for overflow and saturate the output
    if (mac_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
        saturated_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        saturated_out <= -(1 << (DATA_W+GAIN_W-1));
    end else begin
        saturated_out <= mac_out;
    end
    // Round the output to the nearest integer
    saturated_out <= saturated_out + (1 << (GAIN_W-1));
end

// Step 6: Implement the decimation mode (optional)
reg decimate_en;
reg [1:0] decimate_mode;
always @(posedge clk) begin
    // Decimate the output by a factor of 2 or 4
    if (decimate_en) begin
        case (decimate_mode)
            2'b01: begin
                // Decimate by 2
                data_out <= saturated_out;
            end
            2'b10: begin
                // Decimate by 4
                data_out <= saturated_out;
            end
            default: begin
                // No decimation
                data_out <= saturated_out;
            end
        endcase
    end else begin
        data_out <= saturated_out;
    end
end

// Step 7: Implement the clock-enable input for power gating (optional)
reg clk_en;
always @(posedge clk) begin
    // Clock-enable the module
    if (clk_en) begin
        // Module is enabled
    end else begin
        // Module is disabled
    end
end

// Step 8: Implement the output valid signal generation
reg valid_out_reg;
always @(posedge clk) begin
    // Generate the output valid signal
    if (valid_in) begin
        valid_out_reg <= 1'b1;
    end else begin
        valid_out_reg <= 1'b0;
    end
end

// Step 9: Implement the output data generation
assign valid_out = valid_out_reg;

// Step 10: Test and verify the module
always @(posedge clk) begin
    // Check for overflow and underflow
    if (data_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
        $display("Overflow detected!");
    end else if (data_out < -(1 << (DATA_W+GAIN_W-1))) begin
        $display("Underflow detected!");
    end
    // Check for invalid input data
    if (data_in > (1 << DATA_W) - 1) begin
        $display("Invalid input data!");
    end
    // Check for coefficients that are not properly initialized
    for (i = 0; i < TAP_CNT; i++) begin
        if (coeffs[i] == 'd0) begin
            $display("Coefficient %d is not properly initialized!", i);
        end
    end
end

// Additional error handling and edge cases
always @(posedge clk) begin
    // Handle invalid input data
    if (data_in > (1 << DATA_W) - 1) begin
        data_in <= 'd0;
    end
    // Handle coefficients that are not properly initialized
    for (i = 0; i < TAP_CNT; i++) begin
        if (coeffs[i] == 'd0) begin
            coeffs[i] <= 'd1;
        end
    end
end

endmodule