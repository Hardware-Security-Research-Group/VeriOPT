// Module Declaration and Parameterization (Implementation Step 1)
module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output reg                   valid_out, // Fix: Changed from wire to reg
    output reg [DATA_W+GAIN_W-1:0] data_out // Fix: Changed from wire to reg
);

// Tap Chain and Coefficient Storage (Implementation Step 2)
reg [DATA_W-1:0] tap_chain [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] coeffs [0:TAP_CNT-1];

// Symmetric Tap Engine (Implementation Step 3)
// Implement the symmetric tap engine
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W+GAIN_W-1:0] filtered_out;
reg [DATA_W+GAIN_W-1:0] sum;
always @(posedge clk) begin
    if (rst) begin
        sum <= 'd0;
    end else begin
        sum <= 'd0;
        for (int i = 0; i < TAP_CNT; i++) begin
            if (i < TAP_CNT/2) begin
                // Use the lower half of the coefficients for the first half of the taps
                sum <= sum + tap_chain[i] * coeffs[i];
            end else begin
                // Use the upper half of the coefficients for the second half of the taps
                sum <= sum + tap_chain[TAP_CNT-1-i] * coeffs[TAP_CNT-1-i];
            end
        end
    end
end

// MAC (Multiply-Accumulate) Unit (Implementation Step 4)
// Implement the MAC unit using a helper module
mac_unit #(.DATA_W(DATA_W), .GAIN_W(GAIN_W)) mac_unit_inst (
    .data_in(tap_chain[0]),
    .coeff(coeffs[0]),
    .mac_out(mac_out)
);

// Pipeline Management (Implementation Step 5)
// Implement the pipeline management
reg [DATA_W-1:0] pipeline [0:TAP_CNT-1];
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Shift the pipeline
        for (int i = TAP_CNT-1; i > 0; i--) begin
            pipeline[i] <= pipeline[i-1];
        end
        pipeline[0] <= data_in;
    end
end

// Saturation and Rounding (Implementation Step 6)
// Implement the saturation and rounding logic
reg [DATA_W+GAIN_W-1:0] saturated_out;
always @(posedge clk) begin
    if (rst) begin
        saturated_out <= 'd0;
    end else begin
        if (sum > (1 << (DATA_W+GAIN_W-1)) - 1) begin
            saturated_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        end else if (sum < -(1 << (DATA_W+GAIN_W-1))) begin
            saturated_out <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            saturated_out <= sum;
        end
    end
end

// Run-Time Decimation Mode (Implementation Step 7)
// Implement the run-time decimation mode
reg decimation_mode;
reg [1:0] decimation_ratio;
always @(posedge clk) begin
    if (rst) begin
        decimation_mode <= 'd0;
        decimation_ratio <= 'd0;
    end else begin
        // Implement the decimation logic
        if (decimation_mode) begin
            if (decimation_ratio == 2'd0) begin
                data_out <= saturated_out;
            end else if (decimation_ratio == 2'd1) begin
                data_out <= saturated_out >> 1;
            end else if (decimation_ratio == 2'd2) begin
                data_out <= saturated_out >> 2;
            end
        end else begin
            data_out <= saturated_out;
        end
    end
end

// Coefficient Reload (Implementation Step 8)
// Implement the coefficient reload logic
reg coefficient_reload;
reg [DATA_W+GAIN_W-1:0] new_coeff;
always @(posedge clk) begin
    if (rst) begin
        coefficient_reload <= 'd0;
        new_coeff <= 'd0;
    end else begin
        // Implement the coefficient reload logic
        if (coefficient_reload) begin
            coeffs[0] <= new_coeff;
        end
    end
end

// Clock-Enable Input (Implementation Step 9)
// Implement the clock-enable input logic
reg clock_enable;
always @(posedge clk) begin
    if (rst) begin
        clock_enable <= 'd0;
    end else begin
        // Implement the clock-enable input logic
        if (clock_enable) begin
            // Clock is enabled
        end else begin
            // Clock is disabled
        end
    end
end

// Output Generation (Implementation Step 10)
// Fix: Added initialization for valid_out and data_out
always @(posedge clk) begin
    if (rst) begin
        valid_out <= 'd0; // Fix: Initialize valid_out
        data_out <= 'd0; // Fix: Initialize data_out
    end else begin
        // Your logic here
    end
end

endmodule

// Helper module for MAC unit
module mac_unit #(
    parameter DATA_W  = 16,
    parameter GAIN_W  = 4
) (
    input      [DATA_W-1:0]     data_in,
    input      [DATA_W+GAIN_W-1:0] coeff,
    output     [DATA_W+GAIN_W-1:0] mac_out
);
    assign mac_out = data_in * coeff;
endmodule