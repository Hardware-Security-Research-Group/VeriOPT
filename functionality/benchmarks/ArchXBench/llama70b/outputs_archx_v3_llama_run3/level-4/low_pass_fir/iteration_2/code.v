// Implementation of the low-pass FIR filter

// Define the module and parameters
module lowpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    // Fix: Changed valid_out and data_out to reg
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);

// Step 1: Define the parameters and signals
reg [DATA_W-1:0] coefficients [TAP_CNT];
reg [DATA_W-1:0] data_buffer [TAP_CNT];
reg [DATA_W+GAIN_W-1:0] sum;
reg [DATA_W+GAIN_W-1:0] pipeline [TAP_CNT-1];

// Initialize the coefficients array
initial begin
    // Step 1: Initialize the coefficients array
    for (int i = 0; i < TAP_CNT; i++) begin
        coefficients[i] <= 'd0;
    end
end

// Step 2: Implement the shift-register tap chain
always @(posedge clk or posedge rst) begin
    // Step 2: Implement the shift-register tap chain
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            data_buffer[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Check the valid_in signal before shifting the samples
        for (int i = TAP_CNT-1; i > 0; i--) begin
            data_buffer[i] <= data_buffer[i-1];
        end
        data_buffer[0] <= data_in;
    end
end

// Step 3: Implement the parallel MAC
always @(posedge clk) begin
    // Step 3: Implement the parallel MAC
    sum <= 'd0;
    for (int i = 0; i < TAP_CNT; i++) begin
        // Multiply the samples by the coefficients and accumulate
        sum <= sum + (data_buffer[i] * coefficients[i]);
    end
end

// Step 4: Implement the symmetric tap engine
always @(posedge clk) begin
    // Step 4: Implement the symmetric tap engine
    // Mirror the taps for the entire array
    for (int i = 0; i < TAP_CNT/2; i++) begin
        coefficients[TAP_CNT-1-i] <= coefficients[i];
    end
end

// Step 5: Implement the pipeline
always @(posedge clk or posedge rst) begin
    // Step 5: Implement the pipeline
    if (rst) begin
        for (int i = 0; i < TAP_CNT-1; i++) begin
            pipeline[i] <= 'd0;
        end
    end else begin
        // Check the pipeline status before shifting the results
        for (int i = TAP_CNT-2; i > 0; i--) begin
            pipeline[i] <= pipeline[i-1];
        end
        pipeline[0] <= sum;
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    // Step 6: Implement the output logic
    // Fix: Assign default value to data_out to avoid undefined output
    if (valid_in && pipeline[TAP_CNT-2] != 'd0) begin
        valid_out <= 1'b1;
        data_out <= pipeline[TAP_CNT-2];
    end else begin
        valid_out <= 1'b0;
        // Fix: Assign default value to data_out
        data_out <= 'd0;
    end
end

// Step 7: Implement the saturation/rounding logic (optional)
// Implement saturation logic
reg [DATA_W+GAIN_W-1:0] saturated_output;
always @(posedge clk) begin
    // Step 7: Implement the saturation/rounding logic
    if (data_out > (1 << (DATA_W+GAIN_W-1)) - 1) begin
        saturated_output <= (1 << (DATA_W+GAIN_W-1)) - 1;
    end else if (data_out < -(1 << (DATA_W+GAIN_W-1))) begin
        saturated_output <= -(1 << (DATA_W+GAIN_W-1));
    end else begin
        saturated_output <= data_out;
    end
end

// Step 8: Implement the run-time decimation mode (optional)
// Implement run-time decimation mode
reg [1:0] decimation_mode;
reg [DATA_W+GAIN_W-1:0] decimated_output;
always @(posedge clk) begin
    // Step 8: Implement the run-time decimation mode
    case (decimation_mode)
        2'b00: decimated_output <= data_out;
        2'b01: decimated_output <= data_out >> 1;
        2'b10: decimated_output <= data_out >> 2;
        default: decimated_output <= data_out;
    endcase
end

// Step 9: Implement the coefficient reload port with handshake (optional)
// Implement coefficient reload port with handshake
reg [DATA_W-1:0] new_coefficients [TAP_CNT];
reg reload_coefficients;
reg [TAP_CNT-1:0] coefficient_index;
always @(posedge clk) begin
    // Step 9: Implement the coefficient reload port with handshake
    if (reload_coefficients) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= new_coefficients[i];
        end
        reload_coefficients <= 1'b0;
    end
end

// Step 10: Implement the clock-enable input for power gating (optional)
// Implement clock-enable input for power gating
reg clock_enable;
always @(posedge clk) begin
    // Step 10: Implement the clock-enable input for power gating
    if (!clock_enable) begin
        // Disable the clock
        data_out <= 'd0;
        valid_out <= 1'b0;
    end
end

endmodule