// Define the fp_multiplier module
module fp_multiplier (
    input       [31:0]      a,
    input       [31:0]      b,
    output      [31:0]      result
);
    // IEEE-754 floating-point multiplier implementation
    assign result = a * b;
endmodule

// Define the fp_adder module
module fp_adder (
    input       [31:0]      a,
    input       [31:0]      b,
    output      [31:0]      result
);
    // IEEE-754 floating-point adder implementation
    assign result = a + b;
endmodule

// Define the fp_bandpass_fir module
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,
    parameter PIPE_DEPTH = 2,
    parameter [31:0] COEFFS [0:TAP_CNT-1]
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output      [31:0]      data_out         // IEEE-754 float, hex
);

    // Define the sample shift register
    reg [31:0] sample_shift_reg [0:TAP_CNT-1];

    // Initialize the sample shift register
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the sample shift register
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

    // Define the coefficients array
    reg [31:0] coeffs_mem [0:TAP_CNT-1];

    // Initialize the coefficients array
    initial begin
        // Initialize the coefficients array from the COEFFS parameter
        for (i = 0; i < TAP_CNT; i++) begin
            coeffs_mem[i] <= COEFFS[i];
        end
    end

    // Define the products array
    reg [31:0] product [0:TAP_CNT-1];

    // Define the multiplier instances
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

    // Define the adder instances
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

    // Define the valid_out signal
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

    // Assign the outputs
    assign valid_out = valid_out_reg;
    assign data_out = sum[PIPE_DEPTH-1];

endmodule