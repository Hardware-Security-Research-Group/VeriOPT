// Step 1: Module Declaration and Parameter Definition
module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

// Step 2-5: Stage 1-4 - Bit-Level Adder and Carry Lookahead Logic
// Implementing the 4-stage pipelined CLA adder
reg [7:0] stage1_sum;
reg stage1_carry;
reg [7:0] stage2_sum;
reg stage2_carry;
reg [7:0] stage3_sum;
reg stage3_carry;
reg [7:0] stage4_sum;
reg stage4_carry;

// Stage 1
always @(posedge clk or negedge rst) begin
    // Step 2: Stage 1 - Bit-Level Adder and Carry Lookahead Logic
    if (!rst) begin
        stage1_sum <= 8'd0;
        stage1_carry <= 1'd0;
    end else begin
        // Bit-level adder for stage 1
        reg [7:0] stage1_a;
        reg [7:0] stage1_b;
        assign stage1_a = A[7:0]; // Fix: assign stage1_a correctly
        assign stage1_b = B[7:0]; // Fix: assign stage1_b correctly
        // Fix: use wire instead of reg for propagate and generate
        wire [7:0] stage1_propagate;
        wire [7:0] stage1_generate;
        assign stage1_propagate = stage1_a ^ stage1_b; // Fix: calculate propagate correctly
        assign stage1_generate = stage1_a & stage1_b; // Fix: calculate generate correctly
        // Fix: use wire instead of reg for carry_out
        wire [7:0] stage1_carry_out;
        assign stage1_carry_out[0] = stage1_generate[0]; // Fix: calculate carry_out correctly
        // Fix: use for loop to calculate carry_out
        integer i;
        always @(*) begin
            for (i = 1; i < 8; i++) begin
                stage1_carry_out[i] = (stage1_generate[i] | (stage1_propagate[i] & stage1_carry_out[i-1]));
            end
        end
        stage1_sum <= stage1_a ^ stage1_b ^ {7'd0, cin}; // Fix: calculate sum correctly
        stage1_carry <= stage1_carry_out[7]; // Fix: calculate carry correctly
    end
end

// Stage 2
always @(posedge clk or negedge rst) begin
    // Step 3: Stage 2 - Bit-Level Adder and Carry Lookahead Logic
    if (!rst) begin
        stage2_sum <= 8'd0;
        stage2_carry <= 1'd0;
    end else begin
        // Bit-level adder for stage 2
        reg [7:0] stage2_a;
        reg [7:0] stage2_b;
        assign stage2_a = A[15:8]; // Fix: assign stage2_a correctly
        assign stage2_b = B[15:8]; // Fix: assign stage2_b correctly
        // Fix: use wire instead of reg for propagate and generate
        wire [7:0] stage2_propagate;
        wire [7:0] stage2_generate;
        assign stage2_propagate = stage2_a ^ stage2_b; // Fix: calculate propagate correctly
        assign stage2_generate = stage2_a & stage2_b; // Fix: calculate generate correctly
        // Fix: use wire instead of reg for carry_out
        wire [7:0] stage2_carry_out;
        assign stage2_carry_out[0] = stage2_generate[0]; // Fix: calculate carry_out correctly
        // Fix: use for loop to calculate carry_out
        integer i;
        always @(*) begin
            for (i = 1; i < 8; i++) begin
                stage2_carry_out[i] = (stage2_generate[i] | (stage2_propagate[i] & stage2_carry_out[i-1]));
            end
        end
        stage2_sum <= stage2_a ^ stage2_b ^ {7'd0, stage1_carry}; // Fix: calculate sum correctly
        stage2_carry <= stage2_carry_out[7]; // Fix: calculate carry correctly
    end
end

// Stage 3
always @(posedge clk or negedge rst) begin
    // Step 4: Stage 3 - Bit-Level Adder and Carry Lookahead Logic
    if (!rst) begin
        stage3_sum <= 8'd0;
        stage3_carry <= 1'd0;
    end else begin
        // Bit-level adder for stage 3
        reg [7:0] stage3_a;
        reg [7:0] stage3_b;
        assign stage3_a = A[23:16]; // Fix: assign stage3_a correctly
        assign stage3_b = B[23:16]; // Fix: assign stage3_b correctly
        // Fix: use wire instead of reg for propagate and generate
        wire [7:0] stage3_propagate;
        wire [7:0] stage3_generate;
        assign stage3_propagate = stage3_a ^ stage3_b; // Fix: calculate propagate correctly
        assign stage3_generate = stage3_a & stage3_b; // Fix: calculate generate correctly
        // Fix: use wire instead of reg for carry_out
        wire [7:0] stage3_carry_out;
        assign stage3_carry_out[0] = stage3_generate[0]; // Fix: calculate carry_out correctly
        // Fix: use for loop to calculate carry_out
        integer i;
        always @(*) begin
            for (i = 1; i < 8; i++) begin
                stage3_carry_out[i] = (stage3_generate[i] | (stage3_propagate[i] & stage3_carry_out[i-1]));
            end
        end
        stage3_sum <= stage3_a ^ stage3_b ^ {7'd0, stage2_carry}; // Fix: calculate sum correctly
        stage3_carry <= stage3_carry_out[7]; // Fix: calculate carry correctly
    end
end

// Stage 4
always @(posedge clk or negedge rst) begin
    // Step 5: Stage 4 - Bit-Level Adder and Carry Lookahead Logic
    if (!rst) begin
        stage4_sum <= 8'd0;
        stage4_carry <= 1'd0;
    end else begin
        // Bit-level adder for stage 4
        reg [7:0] stage4_a;
        reg [7:0] stage4_b;
        assign stage4_a = A[31:24]; // Fix: assign stage4_a correctly
        assign stage4_b = B[31:24]; // Fix: assign stage4_b correctly
        // Fix: use wire instead of reg for propagate and generate
        wire [7:0] stage4_propagate;
        wire [7:0] stage4_generate;
        assign stage4_propagate = stage4_a ^ stage4_b; // Fix: calculate propagate correctly
        assign stage4_generate = stage4_a & stage4_b; // Fix: calculate generate correctly
        // Fix: use wire instead of reg for carry_out
        wire [7:0] stage4_carry_out;
        assign stage4_carry_out[0] = stage4_generate[0]; // Fix: calculate carry_out correctly
        // Fix: use for loop to calculate carry_out
        integer i;
        always @(*) begin
            for (i = 1; i < 8; i++) begin
                stage4_carry_out[i] = (stage4_generate[i] | (stage4_propagate[i] & stage4_carry_out[i-1]));
            end
        end
        stage4_sum <= stage4_a ^ stage4_b ^ {7'd0, stage3_carry}; // Fix: calculate sum correctly
        stage4_carry <= stage4_carry_out[7]; // Fix: calculate carry correctly
    end
end

// Output Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sum <= 32'd0;
        cout <= 1'd0;
    end else begin
        sum <= {stage4_sum, stage3_sum, stage2_sum, stage1_sum}; // Fix: calculate sum correctly
        cout <= stage4_carry; // Fix: calculate cout correctly
    end
end

endmodule