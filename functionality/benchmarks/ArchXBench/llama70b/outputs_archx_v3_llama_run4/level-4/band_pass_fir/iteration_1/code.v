// Implementation Step 1: Declare parameters and signals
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

// Implementation Step 2: Generate coefficients
// Fix: Initialize coefficients with a value
reg [DATA_W-1:0] coeffs [0:TAP_CNT-1];
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        coeffs[i] = 1; // Initialize coefficients with a value
    end
end

// Implementation Step 3: Implement FIR filter
reg [DATA_W-1:0] delay_line [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] product [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] sum;

// Fix: Use always_ff instead of always to ensure that the logic is clocked
always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset coefficients, delay line, and sum
        for (int i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 0;
        end
        sum <= 0;
    end else begin
        // Shift delay line
        for (int i = TAP_CNT-1; i > 0; i--) begin
            // Fix: Use non-blocking assignment to prevent race conditions
            delay_line[i] <= delay_line[i-1];
        end

        // Load input sample into delay line
        if (valid_in) begin
            // Fix: Use non-blocking assignment to prevent race conditions
            delay_line[0] <= data_in;
        end

        // Perform convolution operation
        sum <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            // Fix: Use non-blocking assignment to prevent race conditions
            product[i] <= delay_line[i] * coeffs[i];
            // Fix: Use non-blocking assignment to prevent race conditions
            sum <= sum + product[i];
        end

        // Assign output
        if (valid_in) begin
            valid_out <= 1;
            data_out <= sum;
        end else begin
            valid_out <= 0;
            data_out <= 0;
        end
    end
end

// Implementation Step 4: Perform arithmetic operations
// Fix: Use $signed to ensure that the arithmetic operations are signed
always_comb begin
    for (int i = 0; i < TAP_CNT; i++) begin
        product[i] = $signed(delay_line[i]) * $signed(coeffs[i]);
    end
end

// Implementation Step 5: Implement pipeline and latency
// Fix: Use always_ff to ensure that the logic is clocked
always_ff @(posedge clk) begin
    if (valid_in) begin
        valid_out <= 1;
        data_out <= sum;
    end else begin
        valid_out <= 0;
        data_out <= 0;
    end
end

endmodule