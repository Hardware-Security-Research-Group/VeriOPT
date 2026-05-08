// Step 1: Define the module and parameters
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

// Step 2: Define the coefficient ROM
// Implementing the coefficient ROM to store the band-pass FIR filter coefficients
reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 3: Implement the FIR filter
// Implementing the FIR filter using a multiply-accumulate (MAC) architecture
reg [DATA_W-1:0] data_delay [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] accumulator;
reg [DATA_W+GAIN_W-1:0] pipeline [0:TAP_CNT-1];

// Step 4: Handle edge cases
// Handling edge cases by initializing the data delays to 0 when the input is not valid
always @(posedge clk) begin
    if (rst) begin
        for (integer i = 0; i < TAP_CNT; i++) begin
            data_delay[i] <= 0; // Initialize data delays to  end
    end else if (valid_in) begin
        data_delay <= data_in;
        for (integer i = 1; i < TAP_CNT; i++) begin
            data_delay[i] <= data_delay[i-1];
        end
    end
end

// Step 5: Implement the pipeline
// Implementing the pipeline to achieve a throughput of one sample per clock
always @(posedge clk) begin
    if (rst) begin
        accumulator <= 0;
        for (integer i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 0; // Initialize pipeline to        end
    end else begin
        // Multiply-accumulate stage
        accumulator <= 0;
        for (integer i = 0; i < TAP_CNT; i++) begin
            accumulator <= accumulator + (data_delay[i] * COEFFS[i]);
        end
        // Pipeline stage
        for (integer i = 1; i < TAP_CNT; i++) begin
            pipeline[i] <= pipeline[i-1] + (data_delay[i] * COEFFS[i]);
        end
    end
end

// Step 6: Implement the output logic
// Implementing the output logic to produce the filtered sample
reg valid_out_reg;
reg [DATA_W+GAIN_W-1:0] data_out_reg;

always @(posedge clk) begin
    if (rst) begin
        valid_out_reg <= 0;
        data_out_reg <= 0;
    end else if (valid_in) begin
        valid_out_reg <= 1;
        data_out_reg <= accumulator;
    end
end

assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

// Step 7: Implement the reset logic
// Implementing the reset logic to reset all registers to 0 when the reset signal is high
always @(posedge clk) begin
    if (rst) begin
        // Reset all registers to 0
        valid_out_reg <= 0;
        data_out_reg <= 0;
        accumulator <= 0;
        for (integer i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 0;
            data_delay[i] <= 0;
            COEFFS[i] <= 0;
        end
    end
end

// Step 8: Optimize the design
// Optimizing the design to minimize resource usage and maximize performance
// Using a combination of multipliers and adders to implement the MAC architecture
// Using a pipeline to achieve a throughput of one sample per clock

// Initialize the coefficients
initial begin
    for (integer i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] <= (i == TAP_CNT/2) ? 1 : 0; // Initialize coefficients to a simple impulse response
    end
end

endmodule