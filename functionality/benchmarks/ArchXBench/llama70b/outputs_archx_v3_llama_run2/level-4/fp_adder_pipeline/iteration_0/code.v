module fp_adder_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output [31:0] result,
    output valid_out
);

// Step 1: Unpack Operands (Stage 1)
reg [31:0] unpacked_a;
reg [31:0] unpacked_b;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        unpacked_a <= 32'd0;
        unpacked_b <= 32'd0;
    end else if (valid_in) begin
        // Extract sign, exponent, and significand
        unpacked_a <= {a[31], a[30:23], a[22:0]};
        unpacked_b <= {b[31], b[30:23], b[22:0]};
    end
end

// Step 2: Exponent Alignment and Significand Shift (Stage 2)
reg [8:0] exp_a;
reg [8:0] exp_b;
reg [23:0] sig_a;
reg [23:0] sig_b;
reg [23:0] shifted_sig;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        exp_a <= 9'd0;
        exp_b <= 9'd0;
        sig_a <= 24'd0;
        sig_b <= 24'd0;
        shifted_sig <= 24'd0;
    end else if (valid_in) begin
        // Extract exponents and significands
        exp_a <= unpacked_a[30:23];
        exp_b <= unpacked_b[30:23];
        sig_a <= unpacked_a[22:0];
        sig_b <= unpacked_b[22:0];
        
        // Shift significand based on exponent difference
        if (exp_a > exp_b) begin
            shifted_sig <= sig_b >> (exp_a - exp_b);
        end else if (exp_b > exp_a) begin
            shifted_sig <= sig_a >> (exp_b - exp_a);
        end else begin
            shifted_sig <= sig_a;
        end
    end
end

// Step 3: Add/Sub Significands (Stage 3)
reg [24:0] add_sub_result;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        add_sub_result <= 25'd0;
    end else if (valid_in) begin
        // Perform addition or subtraction
        if (add_sub) begin
            add_sub_result <= sig_a + shifted_sig;
        end else begin
            add_sub_result <= sig_a - shifted_sig;
        end
    end
end

// Step 4: Normalize Result (Stage 4)
reg [8:0] normalized_exp;
reg [23:0] normalized_sig;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        normalized_exp <= 9'd0;
        normalized_sig <= 24'd0;
    end else if (valid_in) begin
        // Normalize result
        if (add_sub_result[24]) begin
            normalized_exp <= exp_a + 1;
            normalized_sig <= add_sub_result[23:0];
        end else begin
            normalized_exp <= exp_a;
            normalized_sig <= add_sub_result[23:0];
        end
    end
end

// Step 5: Round and Pack into IEEE-754 Format (Stage 5)
reg [31:0] packed_result;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        packed_result <= 32'd0;
    end else if (valid_in) begin
        // Round result
        if (add_sub_result[24]) begin
            packed_result <= {unpacked_a[31], normalized_exp, normalized_sig};
        end else begin
            packed_result <= {unpacked_a[31], normalized_exp, normalized_sig};
        end
    end
end

// Step 6: Implement Pipeline Stages
reg [31:0] stage1_out;
reg [31:0] stage2_out;
reg [31:0] stage3_out;
reg [31:0] stage4_out;
reg [31:0] stage5_out;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        stage1_out <= 32'd0;
        stage2_out <= 32'd0;
        stage3_out <= 32'd0;
        stage4_out <= 32'd0;
        stage5_out <= 32'd0;
    end else begin
        // Pipeline stages
        stage1_out <= unpacked_a;
        stage2_out <= unpacked_b;
        stage3_out <= add_sub_result;
        stage4_out <= normalized_exp;
        stage5_out <= packed_result;
    end
end

// Step 7: Implement Detection Logic
reg detection_result;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        detection_result <= 1'd0;
    end else if (valid_in) begin
        // Detect special cases
        if (unpacked_a[31:23] == 8'd255 || unpacked_b[31:23] == 8'd255) begin
            detection_result <= 1'd1;
        end else if (unpacked_a[22:0] == 24'd0 || unpacked_b[22:0] == 24'd0) begin
            detection_result <= 1'd1;
        end else begin
            detection_result <= 1'd0;
        end
    end
end

// Step 8: Implement Output Logic
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'd0;
    end else if (valid_in) begin
        // Output result and valid signal
        result <= packed_result;
        valid_out_reg <= 1'd1;
    end else begin
        valid_out_reg <= 1'd0;
    end
end

// Output signals
assign result = stage5_out;
assign valid_out = valid_out_reg;

endmodule

module fp_pipeline_controller #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input valid_in,
    output valid_out
);
reg [LATENCY-1:0] valid_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_reg <= {LATENCY{1'd0}};
    end else if (valid_in) begin
        // Shift valid signal through pipeline
        valid_reg <= {valid_in, valid_reg[LATENCY-2:0]};
    end else begin
        valid_reg <= {LATENCY{1'd0}};
    end
end
assign valid_out = valid_reg[LATENCY-1];
endmodule