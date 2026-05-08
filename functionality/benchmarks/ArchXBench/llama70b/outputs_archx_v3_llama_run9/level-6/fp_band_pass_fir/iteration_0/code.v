// Step 1: Define the module and its parameters
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output      [31:0]      data_out         // IEEE-754 float, hex
);

// Step 2: Implement the shift-register to store the latest TAP_CNT samples
reg [31:0] sample_shift_reg [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the shift-register
        for (i = 0; i < TAP_CNT; i++) begin
            sample_shift_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples and add the new sample
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_shift_reg[i] <= sample_shift_reg[i-1];
        end
        sample_shift_reg[0] <= data_in;
    end
end

// Step 3: Implement the pipelined IEEE-754 multiplier for each tap
module fp_multiplier (
    input       [31:0]      a,
    input       [31:0]      b,
    output      [31:0]      result
);
    // IEEE-754 floating-point multiplier implementation
    // ...
endmodule

reg [31:0] coeffs_mem [0:TAP_CNT-1];
reg [31:0] product [0:TAP_CNT-1];
integer j;
always @(posedge clk) begin
    // Multiply each sample by the corresponding coefficient
    for (j = 0; j < TAP_CNT; j++) begin
        fp_multiplier u_fp_multiplier (
            .a(sample_shift_reg[j]),
            .b(coeffs_mem[j]),
            .result(product[j])
        );
    end
end

// Step 4: Implement the pipelined tree of IEEE-754 adders to accumulate the products
module fp_adder (
    input       [31:0]      a,
    input       [31:0]      b,
    output      [31:0]      result
);
    // IEEE-754 floating-point adder implementation
    // ...
endmodule

reg [31:0] sum [0:PIPE_DEPTH-1];
always @(posedge clk) begin
    // Accumulate the products using a pipelined tree of adders
    sum[0] <= product[0];
    for (j = 1; j < TAP_CNT; j++) begin
        fp_adder u_fp_adder (
            .a(sum[j-1]),
            .b(product[j]),
            .result(sum[j])
        );
    end
end

// Step 5: Implement the zero-extension for the first TAP_CNT-1 cycles after reset
reg [31:0] zero_extended_sample;
always @(posedge clk) begin
    if (rst) begin
        // Reset the zero-extension counter
        zero_extended_sample <= 32'd0;
    end else if (valid_in) begin
        // Zero-extend the input data for the first TAP_CNT-1 cycles
        if (sample_shift_reg[0] == 32'd0) begin
            zero_extended_sample <= 32'd0;
        end else begin
            zero_extended_sample <= sample_shift_reg[0];
        end
    end
end

// Step 6: Implement the valid_out assertion logic
reg valid_out_reg;
always @(posedge clk) begin
    if (rst) begin
        // Reset the valid_out signal
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        // Assert valid_out after TAP_CNT-1 cycles
        if (sample_shift_reg[TAP_CNT-1] != 32'd0) begin
            valid_out_reg <= 1'b1;
        end else begin
            valid_out_reg <= 1'b0;
        end
    end
end

// Step 7: Implement the runtime coefficient update bus (optional)
// ...

// Step 8: Implement the parameterizable multiplier/adder pipeline depth (optional)
// ...

// Step 9: Implement the ability to bypass the filter (UNITY_GAIN mode) (optional)
// ...

// Step 10: Integrate the modules and assign outputs
assign valid_out = valid_out_reg;
assign data_out = sum[PIPE_DEPTH-1];

endmodule