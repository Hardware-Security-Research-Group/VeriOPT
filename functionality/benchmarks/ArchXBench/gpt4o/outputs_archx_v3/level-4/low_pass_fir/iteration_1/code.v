// Step 1: Define the Module and Parameters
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

// Define the coefficients
reg [DATA_W-1:0] coeffs [TAP_CNT-1:0];

// Step 2: Implement the Shift-Register Tap Chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0]; // Shift-register tap chain
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the tap chain
        for (int i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Shift the tap chain
        for (int i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end
end

// Step 3: Implement the Parallel MAC Unit
reg [DATA_W+GAIN_W-1:0] mac_output; // MAC output register
always @(*) begin
    mac_output = 'd0;
    for (int i = 0; i < TAP_CNT; i++) begin
        // Implement symmetric tap set to halve multiplier count
        if (i < TAP_CNT/2) begin
            mac_output += tap_chain[i] * coeffs[i];
        end else begin
            mac_output += tap_chain[TAP_CNT-1-i] * coeffs[TAP_CNT-1-i];
        end
    end
end

// Step 4: Implement the Coefficient Storage and Reload
reg coeff_reload; // Coefficient reload signal
reg [DATA_W-1:0] coeff_data [TAP_CNT-1:0]; // Coefficient data
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize coefficients to 0
        for (int i = 0; i < TAP_CNT; i++) begin
            coeffs[i] <= 'd0;
        end
    end else if (coeff_reload) begin
        // Reload coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            coeffs[i] <= coeff_data[i];
        end
    end
end

// Step 5: Implement the Saturation/Rounding Unit
reg [DATA_W+GAIN_W-1:0] saturated_output; // Saturated output register
always @(*) begin
    // Implement saturation or rounding
    if (mac_output > (1 << (DATA_W+GAIN_W-1)) - 1) begin
        saturated_output = (1 << (DATA_W+GAIN_W-1)) - 1;
    end else if (mac_output < -(1 << (DATA_W+GAIN_W-1))) begin
        saturated_output = -(1 << (DATA_W+GAIN_W-1));
    end else begin
        saturated_output = mac_output;
    end
end

// Step 6: Implement the Decimation Mode (Optional)
reg decimate_enable; // Decimation enable signal
reg [1:0] decimate_ratio; // Decimation ratio
reg [DATA_W+GAIN_W-1:0] decimated_output; // Decimated output
always @(*) begin
    // Implement decimation mode
    if (decimate_enable) begin
        case (decimate_ratio)
            2'b00: decimated_output = saturated_output;
            2'b01: decimated_output = saturated_output >> 1;
            2'b10: decimated_output = saturated_output >> 2;
            2'b11: decimated_output = saturated_output >> 3;
        endcase
    end else begin
        decimated_output = saturated_output;
    end
end

// Step 7: Implement the Clock-Enable Input for Power Gating (Optional)
reg clock_enable; // Clock-enable signal
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize clock enable to 1
        clock_enable <= 1'b1;
    end
end

// Step 8: Implement the Output Valid Signal
reg valid_out_reg; // Output valid register
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (clock_enable) begin
        valid_out_reg <= valid_in;
    end else begin
        valid_out_reg <= 1'b0;
    end
end
assign valid_out = valid_out_reg;

// Step 9: Implement the Filtered Sample Output
assign data_out = decimated_output;

endmodule