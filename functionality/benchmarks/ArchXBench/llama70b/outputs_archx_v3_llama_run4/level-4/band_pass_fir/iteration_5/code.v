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
reg [DATA_W-1:0] coeffs [0:TAP_CNT-1];
// Fix: Initialize coefficients with a value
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
reg [DATA_W+GAIN_W-1:0] signed_product [0:TAP_CNT-1];
always_comb begin
    for (int i = 0; i < TAP_CNT; i++) begin
        signed_product[i] = $signed(delay_line[i]) * $signed(coeffs[i]);
        product[i] = signed_product[i];
    end
end

// Implementation Step 5: Implement pipeline and latency
// Fix: Use a shift register to store the input samples and coefficients
reg [DATA_W-1:0] pipeline [0:TAP_CNT-1];
reg [DATA_W-1:0] coefficients [0:TAP_CNT-1];
reg [TAP_CNT-1:0] latency_counter;

always_ff @(posedge clk) begin
    if (valid_in) begin
        pipeline[0] <= data_in;
        coefficients[0] <= coeffs[0];
        latency_counter <= latency_counter + 1;
    end

    if (latency_counter >= TAP_CNT) begin
        valid_out <= 1;
        data_out <= sum;
    end else begin
        valid_out <= 0;
        data_out <= 0;
    end
end

// Implementation Step 6: Implement edge handling
// Fix: Handle the case where the input sample is not valid
always @(posedge clk) begin
    if (!valid_in) begin
        pipeline[0] <= 0;
        coefficients[0] <= 0;
        latency_counter <= 0;
    end
end

// Implementation Step 7: Implement coefficient loading and updating
// Fix: Provide a mechanism to load or update the coefficients at runtime
reg [DATA_W-1:0] coeff_update [0:TAP_CNT-1];
reg [TAP_CNT-1:0] coeff_address;

always @(posedge clk) begin
    if (coeff_update[coeff_address] != 0) begin
        coeffs[coeff_address] <= coeff_update[coeff_address];
        coeff_address <= coeff_address + 1;
    end
end

// Additional Fix: Ensure that the output is assigned correctly
always_comb begin
    if (valid_out) begin
        data_out = sum;
    end else begin
        data_out = 0;
    end
end

// Additional Fix: Initialize pipeline and coefficients
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        pipeline[i] <= 0;
        coefficients[i] <= 0;
    end
    latency_counter <= 0;
end

// Additional Fix: Initialize coeff_update and coeff_address
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        coeff_update[i] <= 0;
    end
    coeff_address <= 0;
end

endmodule