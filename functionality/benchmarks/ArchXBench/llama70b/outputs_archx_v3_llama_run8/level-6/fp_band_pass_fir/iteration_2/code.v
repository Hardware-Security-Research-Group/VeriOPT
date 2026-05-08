// Step 1: Module Declaration and Parameterization
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output      [31:0]      data_out,         // IEEE-754 float, hex
    output      [31:0]      coeffs [0:TAP_CNT-1] // Add coeffs array as a port
);

// Step 2: Shift Register Implementation
reg [31:0] shift_reg [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize shift register to zeros
        for (i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift in new sample and shift out old sample
        for (i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end
end

// Step 3: Coefficient Memory Implementation
reg [31:0] coeffs_mem [0:TAP_CNT-1];
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize coefficient memory to zeros
        for (j = 0; j < TAP_CNT; j++) begin
            coeffs_mem[j] <= 32'd0;
        end
    end
end

// Step 4: Pipelined Multiplier Implementation
wire [31:0] multiplier_out [0:TAP_CNT-1];
integer k;
generate
    for (genvar k = 0; k < TAP_CNT; k++) begin
        // Step 4.1: Instantiate pipelined multiplier module
        fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) multiplier_inst (
            .clk(clk),
            .rst(rst),
            .a(shift_reg[k]), // Add index k to shift_reg
            .b(coeffs_mem[k]), // Add index k to coeffs_mem
            .out(multiplier_out[k])
        );
    end
endgenerate

// Step 5: Pipelined Adder Tree Implementation
wire [31:0] adder_tree_out;
integer l;
// Step 5.1: Instantiate pipelined adder tree module
fp_adder_tree #(.PIPE_DEPTH(PIPE_DEPTH), .TAP_CNT(TAP_CNT)) adder_tree_inst (
    .rst(rst), // Add rst port
    .in(multiplier_out),
    .out(adder_tree_out)
);

// Step 6: Zero-Extension and Pipeline Filling
reg [31:0] pipeline_fill;
integer m;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        pipeline_fill <= 32'd0;
    end else if (valid_in && (pipeline_fill < TAP_CNT-1)) begin
        pipeline_fill <= pipeline_fill + 1;
    end else if (!valid_in) begin
        pipeline_fill <= 0;
    end
end

// Step 7: Valid Out and Data Out Generation
assign valid_out = (pipeline_fill == TAP_CNT-1);
assign data_out = adder_tree_out;

// Step 8: Runtime Coefficient Update (Optional)
// Step 8.1: Add coefficient update logic
reg [31:0] coeffs_update [0:TAP_CNT-1];
integer n;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (n = 0; n < TAP_CNT; n++) begin
            coeffs_update[n] <= 32'd0;
        end
    end else begin
        // Update coefficients here
        // For example:
        coeffs_update[0] <= 32'h3f800000; // 1.0
        coeffs_update[1] <= 32'h3f800000; // 1.0
        // ...
        for (n = 0; n < TAP_CNT; n++) begin
            coeffs_mem[n] <= coeffs_update[n];
        end
    end
end

// Step 9: Parameterizable Multiplier/Adder Pipeline Depth (Optional)
// Step 9.1: Add pipeline depth control logic
reg [31:0] pipeline_depth_control;
integer o;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        pipeline_depth_control <= 32'd0;
    end else begin
        // Update pipeline depth here
        // For example:
        pipeline_depth_control <= 32'd2;
        // ...
    end
end

// Step 10: Bypass Filter (UNITY_GAIN mode) (Optional)
// Step 10.1: Add bypass filter logic
reg bypass_filter;
integer p;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        bypass_filter <= 1'b0;
    end else begin
        // Update bypass filter here
        // For example:
        bypass_filter <= 1'b1;
        // ...
    end
end

endmodule

// Helper module: fp_multiplier
module fp_multiplier #(
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input       [31:0]      a,
    input       [31:0]      b,
    output      [31:0]      out
);
reg [31:0] multiplier_pipe [0:PIPE_DEPTH-1];
integer q;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (q = 0; q < PIPE_DEPTH; q++) begin
            multiplier_pipe[q] <= 32'd0;
        end
    end else begin
        multiplier_pipe[0] <= a * b;
        for (q = 1; q < PIPE_DEPTH; q++) begin
            multiplier_pipe[q] <= multiplier_pipe[q-1];
        end
    end
end
assign out = multiplier_pipe[PIPE_DEPTH-1];
endmodule

// Helper module: fp_adder_tree
module fp_adder_tree #(
    parameter PIPE_DEPTH = 2,
    parameter TAP_CNT = 63
) (
    input                   rst,
    input       [31:0]      in [0:TAP_CNT-1],
    output      [31:0]      out
);
reg [31:0] adder_tree_pipe [0:PIPE_DEPTH-1];
integer r;
always @(posedge rst) begin // Changed to posedge rst
    for (r = 0; r < PIPE_DEPTH; r++) begin
        adder_tree_pipe[r] <= 32'd0;
    end
end
always @(*) begin // Changed to always @(*)
    adder_tree_pipe[0] <= in[0] + in[1];
    for (r = 1; r < PIPE_DEPTH; r++) begin
        adder_tree_pipe[r] <= adder_tree_pipe[r-1];
    end
    // Add all taps of the filter
    for (r = 2; r < TAP_CNT; r++) begin
        adder_tree_pipe[0] <= adder_tree_pipe[0] + in[r];
    end
end
assign out = adder_tree_pipe[PIPE_DEPTH-1];
endmodule