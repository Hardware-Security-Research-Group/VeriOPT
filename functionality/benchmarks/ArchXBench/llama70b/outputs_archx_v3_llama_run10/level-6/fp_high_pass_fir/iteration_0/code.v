// Step 1: Define the Module and Parameters
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the Tapped Delay Line
reg [31:0] sample_delay_line [TAP_CNT-1:0];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the delay line to zero
        for (i = 0; i < TAP_CNT; i++) begin
            sample_delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples in the delay line
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_delay_line[i] <= sample_delay_line[i-1];
        end
        sample_delay_line[0] <= data_in;
    end
end

// Step 3: Implement the Coefficient Storage
reg [31:0] coefficient_mem [TAP_CNT-1:0];

// Step 4: Implement the Multiply-Accumulate (MAC) Pipeline
reg [31:0] mac_pipeline [PIPE_DEPTH-1:0][TAP_CNT-1:0];
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the MAC pipeline to zero
        for (i = 0; i < PIPE_DEPTH; i++) begin
            for (j = 0; j < TAP_CNT; j++) begin
                mac_pipeline[i][j] <= 32'd0;
            end
        end
    end else begin
        // Perform the multiply-accumulate operation
        for (i = 0; i < TAP_CNT; i++) begin
            mac_pipeline[0][i] <= sample_delay_line[i] * coefficient_mem[i];
        end
        for (i = 1; i < PIPE_DEPTH; i++) begin
            for (j = 0; j < TAP_CNT; j++) begin
                mac_pipeline[i][j] <= mac_pipeline[i-1][j] + mac_pipeline[i-1][j+1];
            end
        end
    end
end

// Step 5: Implement the Adder Tree
reg [31:0] adder_tree [PIPE_DEPTH-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the adder tree to zero
        for (i = 0; i < PIPE_DEPTH; i++) begin
            adder_tree[i] <= 32'd0;
        end
    end else begin
        // Perform the adder tree operation
        for (i = 0; i < PIPE_DEPTH; i++) begin
            adder_tree[i] <= mac_pipeline[i][TAP_CNT-1];
            for (j = TAP_CNT-2; j >= 0; j--) begin
                adder_tree[i] <= adder_tree[i] + mac_pipeline[i][j];
            end
        end
    end
end

// Step 6: Implement the Zero-Extension and Initial Sample Handling
reg [31:0] zero_extended_sample;
reg [31:0] initial_sample_count;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the zero-extended sample to zero
        zero_extended_sample <= 32'd0;
        // Initialize the initial sample count to zero
        initial_sample_count <= 32'd0;
    end else if (valid_in) begin
        // Zero-extend the input sample for the initial TAP_CNT-1 cycles
        if (initial_sample_count < TAP_CNT-1) begin
            zero_extended_sample <= 32'd0;
            initial_sample_count <= initial_sample_count + 1;
        end else begin
            zero_extended_sample <= data_in;
        end
    end
end

// Step 7: Implement the Valid Out Signal Generation
reg valid_out_signal;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the valid out signal to zero
        valid_out_signal <= 1'b0;
    end else begin
        // Generate the valid out signal when enough samples have been fed into the pipeline
        if (initial_sample_count >= TAP_CNT-1) begin
            valid_out_signal <= 1'b1;
        end else begin
            valid_out_signal <= 1'b0;
        end
    end
end

// Step 8: Implement the Coefficient Symmetry Optimization (Optional)
// Not implemented in this code

// Step 9: Implement the Runtime Coefficient Update (Optional)
// Not implemented in this code

// Step 10: Implement the Floating-Point Rounding Mode Selection (Optional)
// Not implemented in this code

// Output the result
assign data_out = adder_tree[PIPE_DEPTH-1];
assign valid_out = valid_out_signal;

endmodule