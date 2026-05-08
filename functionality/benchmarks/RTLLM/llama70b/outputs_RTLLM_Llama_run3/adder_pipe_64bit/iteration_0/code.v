// Step 1: Define the module and its ports
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

// Step 2: Define the internal registers and signals
reg [63:0] stage1_a, stage1_b;
reg [63:0] stage2_a, stage2_b;
reg [63:0] stage3_a, stage3_b;
reg [63:0] stage4_a, stage4_b;
reg [63:0] stage5_a, stage5_b;
reg [63:0] stage6_a, stage6_b;
reg [63:0] stage7_a, stage7_b;
reg [63:0] stage8_a, stage8_b;
reg [63:0] stage9_a, stage9_b;
reg [63:0] stage10_a, stage10_b;
reg [63:0] stage11_a, stage11_b;
reg [63:0] stage12_a, stage12_b;
reg [63:0] stage13_a, stage13_b;
reg [63:0] stage14_a, stage14_b;
reg [63:0] stage15_a, stage15_b;
reg [63:0] stage16_a, stage16_b;

reg [63:0] sum1, sum2, sum3, sum4, sum5, sum6, sum7, sum8, sum9, sum10, sum11, sum12, sum13, sum14, sum15, sum16;
reg carry1, carry2, carry3, carry4, carry5, carry6, carry7, carry8, carry9, carry10, carry11, carry12, carry13, carry14, carry15, carry16;

reg full, empty;

// Step 3: Implement the pipeline stages
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Implement the first pipeline stage
    if (!rst_n) begin
        stage1_a <= 64'd0;
        stage1_b <= 64'd0;
    end else if (i_en) begin
        stage1_a <= adda;
        stage1_b <= addb;
    end

    // Step 3b: Implement the subsequent pipeline stages
    if (!rst_n) begin
        stage2_a <= 64'd0;
        stage2_b <= 64'd0;
    end else begin
        stage2_a <= stage1_a;
        stage2_b <= stage1_b;
    end

    if (!rst_n) begin
        stage3_a <= 64'd0;
        stage3_b <= 64'd0;
    end else begin
        stage3_a <= stage2_a;
        stage3_b <= stage2_b;
    end

    if (!rst_n) begin
        stage4_a <= 64'd0;
        stage4_b <= 64'd0;
    end else begin
        stage4_a <= stage3_a;
        stage4_b <= stage3_b;
    end

    if (!rst_n) begin
        stage5_a <= 64'd0;
        stage5_b <= 64'd0;
    end else begin
        stage5_a <= stage4_a;
        stage5_b <= stage4_b;
    end

    if (!rst_n) begin
        stage6_a <= 64'd0;
        stage6_b <= 64'd0;
    end else begin
        stage6_a <= stage5_a;
        stage6_b <= stage5_b;
    end

    if (!rst_n) begin
        stage7_a <= 64'd0;
        stage7_b <= 64'd0;
    end else begin
        stage7_a <= stage6_a;
        stage7_b <= stage6_b;
    end

    if (!rst_n) begin
        stage8_a <= 64'd0;
        stage8_b <= 64'd0;
    end else begin
        stage8_a <= stage7_a;
        stage8_b <= stage7_b;
    end

    if (!rst_n) begin
        stage9_a <= 64'd0;
        stage9_b <= 64'd0;
    end else begin
        stage9_a <= stage8_a;
        stage9_b <= stage8_b;
    end

    if (!rst_n) begin
        stage10_a <= 64'd0;
        stage10_b <= 64'd0;
    end else begin
        stage10_a <= stage9_a;
        stage10_b <= stage9_b;
    end

    if (!rst_n) begin
        stage11_a <= 64'd0;
        stage11_b <= 64'd0;
    end else begin
        stage11_a <= stage10_a;
        stage11_b <= stage10_b;
    end

    if (!rst_n) begin
        stage12_a <= 64'd0;
        stage12_b <= 64'd0;
    end else begin
        stage12_a <= stage11_a;
        stage12_b <= stage11_b;
    end

    if (!rst_n) begin
        stage13_a <= 64'd0;
        stage13_b <= 64'd0;
    end else begin
        stage13_a <= stage12_a;
        stage13_b <= stage12_b;
    end

    if (!rst_n) begin
        stage14_a <= 64'd0;
        stage14_b <= 64'd0;
    end else begin
        stage14_a <= stage13_a;
        stage14_b <= stage13_b;
    end

    if (!rst_n) begin
        stage15_a <= 64'd0;
        stage15_b <= 64'd0;
    end else begin
        stage15_a <= stage14_a;
        stage15_b <= stage14_b;
    end

    if (!rst_n) begin
        stage16_a <= 64'd0;
        stage16_b <= 64'd0;
    end else begin
        stage16_a <= stage15_a;
        stage16_b <= stage15_b;
    end
end

// Step 4: Implement the output enable signal (o_en) logic
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Reset the output enable signal
    if (!rst_n) begin
        o_en <= 1'b0;
    end else begin
        // Step 4b: Set the output enable signal based on the pipeline stages
        if (stage16_a != 0 || stage16_b != 0) begin
            o_en <= 1'b1;
        end else begin
            o_en <= 1'b0;
        end
    end
end

// Step 5: Implement the result calculation and output
always @(posedge clk or negedge rst_n) begin
    // Step 5a: Reset the result
    if (!rst_n) begin
        result <= 65'd0;
    end else begin
        // Step 5b: Calculate the sum and carry for each bit position
        sum1 <= stage1_a[0] + stage1_b[0];
        carry1 <= stage1_a[0] & stage1_b[0];

        sum2 <= stage2_a[1] + stage2_b[1] + carry1;
        carry2 <= (stage2_a[1] & stage2_b[1]) | (stage2_a[1] & carry1) | (stage2_b[1] & carry1);

        sum3 <= stage3_a[2] + stage3_b[2] + carry2;
        carry3 <= (stage3_a[2] & stage3_b[2]) | (stage3_a[2] & carry2) | (stage3_b[2] & carry2);

        sum4 <= stage4_a[3] + stage4_b[3] + carry3;
        carry4 <= (stage4_a[3] & stage4_b[3]) | (stage4_a[3] & carry3) | (stage4_b[3] & carry3);

        sum5 <= stage5_a[4] + stage5_b[4] + carry4;
        carry5 <= (stage5_a[4] & stage5_b[4]) | (stage5_a[4] & carry4) | (stage5_b[4] & carry4);

        sum6 <= stage6_a[5] + stage6_b[5] + carry5;
        carry6 <= (stage6_a[5] & stage6_b[5]) | (stage6_a[5] & carry5) | (stage6_b[5] & carry5);

        sum7 <= stage7_a[6] + stage7_b[6] + carry6;
        carry7 <= (stage7_a[6] & stage7_b[6]) | (stage7_a[6] & carry6) | (stage7_b[6] & carry6);

        sum8 <= stage8_a[7] + stage8_b[7] + carry7;
        carry8 <= (stage8_a[7] & stage8_b[7]) | (stage8_a[7] & carry7) | (stage8_b[7] & carry7);

        sum9 <= stage9_a[8] + stage9_b[8] + carry8;
        carry9 <= (stage9_a[8] & stage9_b[8]) | (stage9_a[8] & carry8) | (stage9_b[8] & carry8);

        sum10 <= stage10_a[9] + stage10_b[9] + carry9;
        carry10 <= (stage10_a[9] & stage10_b[9]) | (stage10_a[9] & carry9) | (stage10_b[9] & carry9);

        sum11 <= stage11_a[10] + stage11_b[10] + carry10;
        carry11 <= (stage11_a[10] & stage11_b[10]) | (stage11_a[10] & carry10) | (stage11_b[10] & carry10);

        sum12 <= stage12_a[11] + stage12_b[11] + carry11;
        carry12 <= (stage12_a[11] & stage12_b[11]) | (stage12_a[11] & carry11) | (stage12_b[11] & carry11);

        sum13 <= stage13_a[12] + stage13_b[12] + carry12;
        carry13 <= (stage13_a[12] & stage13_b[12]) | (stage13_a[12] & carry12) | (stage13_b[12] & carry12);

        sum14 <= stage14_a[13] + stage14_b[13] + carry13;
        carry14 <= (stage14_a[13] & stage14_b[13]) | (stage14_a[13] & carry13) | (stage14_b[13] & carry13);

        sum15 <= stage15_a[14] + stage15_b[14] + carry14;
        carry15 <= (stage15_a[14] & stage15_b[14]) | (stage15_a[14] & carry14) | (stage15_b[14] & carry14);

        sum16 <= stage16_a[15] + stage16_b[15] + carry15;
        carry16 <= (stage16_a[15] & stage16_b[15]) | (stage16_a[15] & carry15) | (stage16_b[15] & carry15);

        // Step 5c: Output the result
        result <= {carry16, sum16, sum15, sum14, sum13, sum12, sum11, sum10, sum9, sum8, sum7, sum6, sum5, sum4, sum3, sum2, sum1};
    end
end

// Step 6: Implement the full and empty detection logic
always @(posedge clk or negedge rst_n) begin
    // Step 6a: Reset the full and empty flags
    if (!rst_n) begin
        full <= 1'b0;
        empty <= 1'b0;
    end else begin
        // Step 6b: Set the full and empty flags based on the pipeline stages
        if (stage1_a != 0 || stage1_b != 0) begin
            full <= 1'b1;
        end else begin
            full <= 1'b0;
        end

        if (stage16_a == 0 && stage16_b == 0) begin
            empty <= 1'b1;
        end else begin
            empty <= 1'b0;
        end
    end
end

// Step 7: Implement the overflow detection logic
always @(posedge clk or negedge rst_n) begin
    // Step 7a: Reset the overflow flag
    if (!rst_n) begin
        overflow <= 1'b0;
    end else begin
        // Step 7b: Set the overflow flag based on the result
        if (result[64] == 1) begin
            overflow <= 1'b1;
        end else begin
            overflow <= 1'b0;
        end
    end
end

endmodule