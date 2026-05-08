// Implementation Step 1: Top-Level Module Declaration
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
    input                       coefficient_reload_valid,
    input      [DATA_W+GAIN_W-1:0] coefficient_reload,
    output                      coefficient_reload_ack,
    input                       decimation_mode,
    input      [1:0]            decimation_ratio,
    input                       clock_enable
);

// Implementation Step 2: Coefficient Storage and Loading
reg [DATA_W+GAIN_W-1:0] coefficients [TAP_CNT-1:0]; // coefficient storage
reg [DATA_W+GAIN_W-1:0] coefficient_reload_reg; // coefficient reload register
reg coefficient_reload_ack_reg; // coefficient reload acknowledge register
reg [4:0] coefficient_reload_index; // coefficient reload index
reg [DATA_W+GAIN_W-1:0] coefficient_reload_array [TAP_CNT-1:0]; // coefficient reload array

// Implementation of coefficient reload logic
always @(posedge clk) begin
    // Implementation Step 2a: Coefficient Reload Valid Check
    if (coefficient_reload_valid) begin
        // Implementation Step 2b: Coefficient Reload
        // FIX: Assign coefficient_reload to a specific element of coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficient_reload_array[i]; // Assign coefficient_reload_array to coefficients
        end
        coefficient_reload_ack_reg <= 1'b1;
    end else begin
        coefficient_reload_ack_reg <= 1'b0;
    end
end

// Implementation of coefficient reload array logic
always @(posedge clk) begin
    // Implementation Step 2c: Coefficient Reload Array Update
    if (coefficient_reload_valid) begin
        coefficient_reload_array[coefficient_reload_index] <= coefficient_reload; // Assign coefficient_reload to coefficient_reload_array
        coefficient_reload_index <= coefficient_reload_index + 1; // Increment the index
        if (coefficient_reload_index == TAP_CNT) begin
            coefficient_reload_index <= 0; // Reset the index
        end
    end
end

// Implementation Step 3: Shift-Register Tap Chain
reg [DATA_W-1:0] tap_chain [TAP_CNT-1:0]; // shift-register tap chain

// Implementation of the shift-register tap chain
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Implementation Step 3a: Reset Tap Chain
        for (int i = 0; i < TAP_CNT; i++) begin
            tap_chain[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Implementation Step 3b: Shift Tap Chain
        for (int i = TAP_CNT-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end
end

// Implementation Step 4: Parallel MAC (Multiply-Accumulate) Unit
reg [DATA_W+GAIN_W-1:0] mac_out; // parallel MAC output
reg [DATA_W+GAIN_W-1:0] mac_sum; // parallel MAC sum
reg [DATA_W+GAIN_W-1:0] mac_product; // parallel MAC product

// Implementation of the parallel MAC unit
always @(posedge clk) begin
    // Implementation Step 4a: MAC Sum Initialization
    mac_sum <= 'd0;
    // Implementation Step 4b: MAC Calculation
    for (int i = 0; i < TAP_CNT; i++) begin
        mac_product <= tap_chain[i] * coefficients[i];
        mac_sum <= mac_sum + mac_product;
    end
    mac_out <= mac_sum;
end

// Implementation Step 5: Saturation/Rounding Unit (Optional)
reg [DATA_W+GAIN_W-1:0] saturation_out; // saturation/rounding output
reg saturation_overflow; // saturation overflow signal

// Implementation of the saturation/rounding unit
always @(posedge clk) begin
    // Implementation Step 5a: Saturation Check
    if (mac_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
        saturation_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        saturation_overflow <= 1'b1;
    end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
        saturation_out <= -(1 << (DATA_W+GAIN_W-1));
        saturation_overflow <= 1'b1;
    end else begin
        saturation_out <= mac_out;
        saturation_overflow <= 1'b0;
    end
end

// Implementation Step 6: Output Processing
reg valid_out_reg; // output valid register
reg [DATA_W+GAIN_W-1:0] data_out_reg; // output data register

// Implementation of output processing
always @(posedge clk) begin
    // Implementation Step 6a: Output Valid
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        valid_out_reg <= 1'b1;
    end else begin
        valid_out_reg <= 1'b0;
    end
    // Implementation Step 6b: Output Data
    data_out_reg <= saturation_out;
end

// Implementation Step 7: Run-Time Decimation Mode (Optional)
reg [DATA_W+GAIN_W-1:0] decimated_data_out; // decimated output data

// Implementation of run-time decimation mode
always @(posedge clk) begin
    // Implementation Step 7a: Decimation Mode Check
    if (decimation_mode) begin
        // Implementation Step 7b: Decimation Ratio Check
        case (decimation_ratio)
            2'b00: decimated_data_out <= data_out_reg;
            2'b01: decimated_data_out <= data_out_reg >> 1;
            2'b10: decimated_data_out <= data_out_reg >> 2;
            2'b11: decimated_data_out <= data_out_reg >> 3;
        endcase
    end else begin
        decimated_data_out <= data_out_reg;
    end
end

// Implementation Step 8: Clock-Enable Input for Power Gating (Optional)
reg clock_enable_reg; // clock enable register

// Implementation of clock enable logic
always @(posedge clk) begin
    // Implementation Step 8a: Clock Enable Check
    if (clock_enable) begin
        // Implementation Step 8b: Clock Enable Logic
        clock_enable_reg <= 1'b1;
    end else begin
        clock_enable_reg <= 1'b0;
    end
end

// Implementation Step 9: Symmetric Tap Engine
reg [DATA_W+GAIN_W-1:0] symmetric_tap_out; // symmetric tap output
always @(posedge clk) begin
    // Implementation Step 9a: Symmetric Tap Calculation
    symmetric_tap_out <= 'd0;
    for (int i = 0; i < TAP_CNT/2; i++) begin
        symmetric_tap_out <= symmetric_tap_out + (tap_chain[i] * coefficients[i] + tap_chain[TAP_CNT-1-i] * coefficients[TAP_CNT-1-i]);
    end
    if (TAP_CNT % 2 == 1) begin
        symmetric_tap_out <= symmetric_tap_out + (tap_chain[TAP_CNT/2] * coefficients[TAP_CNT/2]);
    end
end

// Implementation Step 10: Validation of Decimation Mode and Ratio
reg decimation_mode_valid; // decimation mode valid register
reg [1:0] decimation_ratio_valid; // decimation ratio valid register
always @(posedge clk) begin
    // Implementation Step 10a: Decimation Mode Valid Check
    if (decimation_mode) begin
        decimation_mode_valid <= 1'b1;
    end else begin
        decimation_mode_valid <= 1'b0;
    end
    // Implementation Step 10b: Decimation Ratio Valid Check
    case (decimation_ratio)
        2'b00: decimation_ratio_valid <= 2'b00;
        2'b01: decimation_ratio_valid <= 2'b01;
        2'b10: decimation_ratio_valid <= 2'b10;
        2'b11: decimation_ratio_valid <= 2'b11;
    endcase
end

// Implementation Step 11: Handling of Invalid Input Data
reg invalid_input_data; // invalid input data register
always @(posedge clk) begin
    // Implementation Step 11a: Invalid Input Data Check
    if (!valid_in) begin
        invalid_input_data <= 1'b1;
    end else begin
        invalid_input_data <= 1'b0;
    end
end

// Implementation Step 12: Handling of Coefficient Reload Failure
reg coefficient_reload_failure; // coefficient reload failure register
always @(posedge clk) begin
    // Implementation Step 12a: Coefficient Reload Failure Check
    if (coefficient_reload_valid && !coefficient_reload_ack_reg) begin
        coefficient_reload_failure <= 1'b1;
    end else begin
        coefficient_reload_failure <= 1'b0;
    end
end

// Implementation Step 13: Additional Error Handling
reg error_occurred; // error occurred register
always @(posedge clk) begin
    // Implementation Step 13a: Error Check
    if (saturation_overflow || invalid_input_data || coefficient_reload_failure) begin
        error_occurred <= 1'b1;
    end else begin
        error_occurred <= 1'b0;
    end
end

// Assign outputs
assign valid_out = valid_out_reg;
assign data_out = decimated_data_out;
assign coefficient_reload_ack = coefficient_reload_ack_reg;

endmodule