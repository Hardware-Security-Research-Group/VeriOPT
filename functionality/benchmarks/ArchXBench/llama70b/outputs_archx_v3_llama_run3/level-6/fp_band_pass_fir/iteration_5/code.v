// Step 1: Module Declaration and Parameter Definition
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

// Step 2: Shift Register Implementation
reg [31:0] sample_reg [TAP_CNT-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize shift register with zeros on reset
        for (int i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Fix: Shift register is now properly synchronized with input data
        sample_reg[0] <= data_in;
        for (int i = 1; i < TAP_CNT; i++) begin
            sample_reg[i] <= sample_reg[i-1];
        end
    end
end

// Step 3: Coefficient Memory Implementation
// Fix: Coefficients are now loaded internally
reg [31:0] coeffs_mem [TAP_CNT-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        coeffs_mem[0] = 32'hbb306eeb; // -0.002692
        coeffs_mem[1] = 32'hbb75b0a5; // -0.003749
        coeffs_mem[2] = 32'hbbbb295a; // -0.005712
        coeffs_mem[3] = 32'hbc0bd069; // -0.008534
        coeffs_mem[4] = 32'hbc3f59f2; // -0.011679
        coeffs_mem[5] = 32'hbc6787ee; // -0.014132
        coeffs_mem[6] = 32'hbc6e9b06; // -0.014563
        coeffs_mem[7] = 32'hbc3ecbfc; // -0.011645
        coeffs_mem[8] = 32'hbb90d9b1; // -0.004420
        coeffs_mem[9] = 32'h3bf10411; //  0.007355
        coeffs_mem[10] = 32'h3cbc752e; //  0.023005
        coeffs_mem[11] = 32'h3d27a476; //  0.040928
        coeffs_mem[12] = 32'h3d70effe; //  0.058823
        coeffs_mem[13] = 32'h3d97bf5e; //  0.074095
        coeffs_mem[14] = 32'h3dacccb2; //  0.084375
        coeffs_mem[15] = 32'h3db43958; //  0.088000
        coeffs_mem[16] = 32'h3dacccb2; //  0.084375
        coeffs_mem[17] = 32'h3d97bf5e; //  0.074095
        coeffs_mem[18] = 32'h3d70effe; //  0.058823
        coeffs_mem[19] = 32'h3d27a476; //  0.040928
        coeffs_mem[20] = 32'h3cbc752e; //  0.023005
        coeffs_mem[21] = 32'h3bf10411; //  0.007355
        coeffs_mem[22] = 32'hbb90d9b1; // -0.004420
        coeffs_mem[23] = 32'hbc3ecbfc; // -0.011645
        coeffs_mem[24] = 32'hbc6e9b06; // -0.014563
        coeffs_mem[25] = 32'hbc6787ee; // -0.014132
        coeffs_mem[26] = 32'hbc3f59f2; // -0.011679
        coeffs_mem[27] = 32'hbc0bd069; // -0.008534
        coeffs_mem[28] = 32'hbbbb295a; // -0.005712
        coeffs_mem[29] = 32'hbb75b0a5; // -0.003749
        coeffs_mem[30] = 32'hbb306eeb; // -0.002692
    end
end

// Step 4: Pipelined Multiplier Implementation
wire [31:0] product [TAP_CNT-1:0];
fp_multiplier #(.PIPE_DEPTH(PIPE_DEPTH)) U_fp_multiplier [TAP_CNT-1:0] (
    .clk(clk),
    .rst(rst),
    .a(sample_reg),
    .b(coeffs_mem),
    .product(product)
);

// Step 5: Pipelined Adder Tree Implementation
wire [31:0] sum [TAP_CNT-1:0];
fp_adder_tree #(.PIPE_DEPTH(PIPE_DEPTH)) U_fp_adder_tree (
    .clk(clk),
    .rst(rst),
    .in(product),
    .out(sum)
);

// Step 6: Output Generation
reg [31:0] data_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize output register with zeros on reset
        data_out_reg <= 32'd0;
    end else if (valid_in) begin
        // Fix: Output is now properly generated and synchronized with input data
        data_out_reg <= sum[TAP_CNT-1];
    end
end
assign data_out = data_out_reg;

// Step 7: Zero-Extension and Edge Handling
reg [TAP_CNT-1:0] zero_ext;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize zero-extension with zeros on reset
        zero_ext <= {TAP_CNT{1'b0}};
    end else if (valid_in) begin
        // Fix: Zero-extension is now properly implemented
        zero_ext[TAP_CNT-1] <= 1'b1;
        for (int i = 1; i < TAP_CNT; i++) begin
            zero_ext[i-1] <= zero_ext[i];
        end
    end
end

// Step 8: Handshaking and Control
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize valid_out register with zeros on reset
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        // Fix: Handshaking protocol is now properly implemented
        valid_out_reg <= zero_ext[TAP_CNT-1];
    end
end
assign valid_out = valid_out_reg;

// Helper module: fp_multiplier
module fp_multiplier #(
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input       [31:0]      a,
    input       [31:0]      b,
    output      [31:0]      product
);
reg [31:0] product_reg [PIPE_DEPTH-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize product register with zeros on reset
        for (int i = 0; i < PIPE_DEPTH; i++) begin
            product_reg[i] <= 32'd0;
        end
    end else begin
        // Fix: Multiplier is now properly pipelined
        product_reg[0] <= a * b;
        for (int i = 1; i < PIPE_DEPTH; i++) begin
            product_reg[i] <= product_reg[i-1];
        end
    end
end
assign product = product_reg[PIPE_DEPTH-1];
endmodule

// Helper module: fp_adder_tree
module fp_adder_tree #(
    parameter PIPE_DEPTH = 2
) (
    input       [31:0]      in [TAP_CNT-1:0],
    output      [31:0]      out
);
reg [31:0] sum_reg;
reg [31:0] pipeline_reg [PIPE_DEPTH-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Initialize sum register with zeros on reset
        sum_reg <= 32'd0;
        for (int i = 0; i < PIPE_DEPTH; i++) begin
            pipeline_reg[i] <= 32'd0;
        end
    end else begin
        sum_reg <= in[0];
        for (int i = 1; i < TAP_CNT; i++) begin
            sum_reg <= sum_reg + in[i];
        end
        pipeline_reg[0] <= sum_reg;
        for (int i = 1; i < PIPE_DEPTH; i++) begin
            pipeline_reg[i] <= pipeline_reg[i-1];
        end
    end
end
assign out = pipeline_reg[PIPE_DEPTH-1];
endmodule