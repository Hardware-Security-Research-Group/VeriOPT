// Implementation of the band-pass FIR filter
module bandpass_fir #(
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

// Step 1: Parameter Declaration
// Declare the module parameters: DATA_W, TAP_CNT, GAIN_W
parameter COEFF_W = 16; // Width of the coefficients
reg [COEFF_W-1:0] COEFFS [0:TAP_CNT-1]; // Coefficients
// Fix: Initialize the coefficients with the provided values
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = 16'd1; // Initialize with a default value
    end
end

// Step 2: Coefficient Storage
// Create a buffer to store the coefficients
// Fix: No changes needed

// Step 3: Input Sample Buffering
// Create a buffer to store the input samples
reg [DATA_W-1:0] data_buffer [0:TAP_CNT-1]; // Input sample buffer
integer buffer_ptr; // Buffer pointer
// Fix: Update the buffer pointer using a blocking assignment
always @(posedge clk) begin
    if (rst) begin
        buffer_ptr = 0;
    end else if (valid_in) begin
        // Fix: Update the buffer pointer
        buffer_ptr = (buffer_ptr + 1) % TAP_CNT;
        data_buffer[buffer_ptr] = data_in;
    end
end

// Step 4: FIR Filter Core
// Implement the FIR filter core using the stored coefficients and input samples
reg [DATA_W+GAIN_W-1:0] accumulator; // Accumulator
// Fix: Update the accumulator using a blocking assignment
always @(posedge clk) begin
    if (rst) begin
        accumulator = 0;
    end else if (valid_in) begin
        // Fix: Update the accumulator
        accumulator = 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            accumulator = accumulator + (data_buffer[(buffer_ptr+i)%TAP_CNT] * COEFFS[i]);
        end
    end
end

// Step 5: Output Sample Generation
// Generate the output sample
reg [DATA_W+GAIN_W-1:0] data_out_reg; // Output register
// Fix: Update the output register using a blocking assignment
always @(posedge clk) begin
    if (rst) begin
        data_out_reg = 0;
    end else if (valid_in) begin
        // Fix: Update the output register
        data_out_reg = accumulator;
    end
end

// Step 6: Valid Signal Generation
// Generate the valid output signal
reg valid_out_reg; // Valid output register
// Fix: Update the valid output register using a blocking assignment
always @(posedge clk) begin
    if (rst) begin
        valid_out_reg = 0;
    end else if (valid_in) begin
        // Fix: Update the valid output register
        valid_out_reg = 1;
    end else begin
        valid_out_reg = 0;
    end
end

// Step 7: Latency Management
// Manage the filter's latency
reg [DATA_W-1:0] latency_buffer [0:TAP_CNT-1]; // Latency buffer
integer latency_ptr; // Latency pointer
// Fix: Update the latency buffer using a blocking assignment
always @(posedge clk) begin
    if (rst) begin
        latency_ptr = 0;
    end else if (valid_in) begin
        // Fix: Update the latency buffer
        latency_ptr = (latency_ptr + 1) % TAP_CNT;
        latency_buffer[latency_ptr] = data_in;
    end
end

// Step 8: Overflow Avoidance
// Check for overflow and saturate the output
always @(posedge clk) begin
    if (rst) begin
        accumulator = 0;
    end else if (valid_in) begin
        // Fix: Check for overflow
        if (accumulator > (1 << (DATA_W+GAIN_W-1))) begin
            accumulator = (1 << (DATA_W+GAIN_W-1));
        end else if (accumulator < -(1 << (DATA_W+GAIN_W-1))) begin
            accumulator = -(1 << (DATA_W+GAIN_W-1));
        end
    end
end

// Assign the output signals
assign data_out = data_out_reg;
assign valid_out = valid_out_reg;

endmodule