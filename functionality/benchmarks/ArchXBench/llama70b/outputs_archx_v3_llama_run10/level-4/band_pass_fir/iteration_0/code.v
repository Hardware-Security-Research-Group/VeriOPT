// Step 1: Define the module and parameters
module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4,
    parameter COEFFS  [0:TAP_CNT-1]
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 2: Implement the coefficient storage
reg [DATA_W-1:0] coeff_mem [0:TAP_CNT-1];
integer i;
always @(*) begin
    for (i = 0; i < TAP_CNT; i++) begin
        // Store coefficients in a memory for access
        coeff_mem[i] = COEFFS[i];
    end
end

// Step 3: Design the FIR filter structure
reg [DATA_W-1:0] delay_line [0:TAP_CNT-1]; // Implement delay line
reg [DATA_W+GAIN_W-1:0] sum; // Accumulator for sum

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the delay line and accumulator
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 0;
        end
        sum <= 0;
    end else if (valid_in) begin
        // Shift the delay line
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in; // Input new sample
    end
end

// Step 4: Handle input and output validity
reg [DATA_W+GAIN_W-1:0] data_out_reg;
reg valid_out_reg;
reg [7:0] counter; // Counter for latency
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out_reg <= 0;
        data_out_reg <= 0;
        counter <= 0;
    end else begin
        // After (TAP_CNT-1) cycles, start outputting valid data
        if (counter < TAP_CNT-1) begin
            counter <= counter + 1;
            valid_out_reg <= 0;
        end else begin
            valid_out_reg <= 1;
        end
        // Compute the filter output
        sum <= 0;
        for (i = 0; i < TAP_CNT; i++) begin
            // Step 6: Implement the arithmetic operations
            // Multiply each sample in the delay line by its corresponding coefficient
            sum <= sum + (delay_line[i] * coeff_mem[i]);
        end
        data_out_reg <= sum;
    end
end

// Step 5: Implement the MAC depth
// Implicitly handled in the convolution operation within the FIR filter structure

// Step 7: Edge handling
// Implicit zero-extension (zero-padding) handled through the use of the delay line
// For explicit handling, consider adding logic to handle the end of the input sequence

// Step 8: Optional floating-point mode
// Not implemented in this version, as it requires significant changes to the arithmetic operations

// Step 9: Resource optimization
// Consider optimizations such as pipelining the filter operation or using more efficient arithmetic structures

// Step 10: Output assignments
assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

endmodule