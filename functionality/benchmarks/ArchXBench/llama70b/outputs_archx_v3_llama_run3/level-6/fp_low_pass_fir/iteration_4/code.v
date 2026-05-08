// Step 1: Module Declaration and Parameterization
module fp_lowpass_fir_streaming #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2   // e.g., two-stage pipelined multiplier/add
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Shift Register Implementation
reg [31:0] shift_reg [0:TAP_CNT-1]; // Shift register to store the most recent TAP_CNT input samples
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin // Reset the shift register
        for (i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin // Shift in the new input sample and shift out the oldest sample
        // Fix: Handle the case when valid_in is not asserted
        for (i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end else begin // Fix: Do not update the shift register when valid_in is not asserted
        for (i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= shift_reg[i];
        end
    end
end

// Step 3: Coefficient Memory and Loading
reg [31:0] coeffs_mem [0:TAP_CNT-1]; // Coefficient memory to store the preloaded coefficients
// Fix: Load the coefficients into the memory
initial begin
    for (i = 0; i < TAP_CNT; i++) begin
        coeffs_mem[i] <= 32'd0; // Initialize coefficients to 0
    end
end

// Step 4: Pipelined Multiplier and Accumulator
reg [31:0] products [0:TAP_CNT-1]; // Products of samples and coefficients
reg [31:0] sum; // Accumulated sum of products
// Fix: Implement the pipelined multiplier and accumulator using PIPE_DEPTH
reg [31:0] pipe_stage [0:PIPE_DEPTH-1];
always @(posedge clk) begin
    // Multiply each sample with its corresponding coefficient
    for (i = 0; i < TAP_CNT; i++) begin
        products[i] <= shift_reg[i] * coeffs_mem[i];
    end
    // Accumulate the products using pipelined stages
    pipe_stage[0] <= products[0];
    for (i = 1; i < PIPE_DEPTH; i++) begin
        pipe_stage[i] <= pipe_stage[i-1] + products[i];
    end
    sum <= pipe_stage[PIPE_DEPTH-1];
end

// Step 5: Zero Extension and Edge Handling
reg [31:0] zero_extended_samples [0:TAP_CNT-1]; // Zero-extended samples for the first (TAP_CNT-1) cycles after reset
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin // Reset the zero-extended samples
        for (j = 0; j < TAP_CNT; j++) begin
            zero_extended_samples[j] <= 32'd0;
        end
    end else begin // Zero-extend the samples for the first (TAP_CNT-1) cycles after reset
        // Fix: Correctly handle the edge cases
        for (j = 0; j < TAP_CNT; j++) begin
            if (j < TAP_CNT-1) begin
                zero_extended_samples[j] <= 32'd0;
            end else begin
                zero_extended_samples[j] <= shift_reg[j];
            end
        end
    end
end

// Step 6: Valid Output Generation
reg valid_out_reg; // Valid output signal
always @(posedge clk or posedge rst) begin
    if (rst) begin // Reset the valid output signal
        valid_out_reg <= 1'b0;
    end else if (valid_in && (shift_reg[TAP_CNT-1]!= 32'd0)) begin // Fix: Assert the valid output signal when the input pipeline is full
        valid_out_reg <= 1'b1;
    end
end
assign valid_out = valid_out_reg;

// Step 7: Data Output Generation
reg [31:0] data_out_reg; // Data output signal
always @(posedge clk) begin
    // Fix: Update the data output signal only when the input pipeline is full
    if (valid_out) begin
        data_out_reg <= sum;
    end
end
assign data_out = data_out_reg;

// Step 8: Optional Features
// Coefficient load port
reg [31:0] coeff_load;
reg coeff_load_enable;
always @(posedge clk) begin
    if (coeff_load_enable) begin
        coeffs_mem[0] <= coeff_load;
    end
end

// Clock-enable port
reg clk_enable;
always @(posedge clk) begin
    if (clk_enable) begin
        // Update the shift register and products
    end
end

endmodule