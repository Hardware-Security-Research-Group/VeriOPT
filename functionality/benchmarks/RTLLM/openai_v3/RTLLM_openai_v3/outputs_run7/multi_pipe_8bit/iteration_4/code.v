module multi_pipe_8bit (
    input clk,                // Clock signal
    input rst_n,              // Active-low reset signal
    input mul_en_in,          // Input enable signal for multiplication
    input [7:0] mul_a,        // 8-bit multiplicand
    input [7:0] mul_b,        // 8-bit multiplier
    output reg mul_en_out,    // Output enable signal
    output reg [15:0] mul_out // 16-bit product output
);

    // Pipeline Enable Signal
    // Fix: Implementing a 3-stage pipeline for the enable signal to match data pipeline latency
    reg [3:0] mul_en_pipeline; // Adjusted length for precise synchronization
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_pipeline <= 0;
        end else begin
            mul_en_pipeline <= {mul_en_pipeline[2:0], mul_en_in}; // Shift enable through pipeline
            mul_en_out <= mul_en_pipeline[3]; // Output enable after full pipeline
        end
    end

    // Input Registers with Pipeline
    // Fix: Implementing a 3-stage pipeline for input registers to match latency
    reg [7:0] mul_a_reg [3:0];
    reg [7:0] mul_b_reg [3:0];
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg[0] <= 0;
            mul_b_reg[0] <= 0;
            mul_a_reg[1] <= 0;
            mul_b_reg[1] <= 0;
            mul_a_reg[2] <= 0;
            mul_b_reg[2] <= 0;
            mul_a_reg[3] <= 0;
            mul_b_reg[3] <= 0;
        end else if (mul_en_in) begin
            mul_a_reg[0] <= mul_a;
            mul_b_reg[0] <= mul_b;
            // Shift pipeline
            mul_a_reg[1] <= mul_a_reg[0];
            mul_b_reg[1] <= mul_b_reg[0];
            mul_a_reg[2] <= mul_a_reg[1];
            mul_b_reg[2] <= mul_b_reg[1];
            mul_a_reg[3] <= mul_a_reg[2];
            mul_b_reg[3] <= mul_b_reg[2];
        end
    end

    // Partial Product Generation with Pipelining
    // Fix: Correct logic for generating partial products for each pipeline stage
    wire [15:0] temp [3:0][7:0];
    genvar i, j;
    generate
        for (j = 0; j < 4; j = j + 1) begin : gen_partial_products_pipeline
            for (i = 0; i < 8; i = i + 1) begin : gen_partial_products
                assign temp[j][i] = (mul_b_reg[j][i]) ? (mul_a_reg[j] << i) : 16'b0;
            end
        end
    endgenerate

    // Partial Sum Calculation with Pipelining
    // Fix: Ensure correct sum calculations for each pipeline stage
    reg [15:0] sum [3:0]; // Adjusted to accommodate proper accumulation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum[0] <= 0;
            sum[1] <= 0;
            sum[2] <= 0;
            sum[3] <= 0;
        end else begin
            // Stage 0
            sum[0] <= temp[0][0] + temp[0][1] + temp[0][2] + temp[0][3] + temp[0][4] + temp[0][5] + temp[0][6] + temp[0][7];

            // Stage 1
            sum[1] <= sum[0];

            // Stage 2
            sum[2] <= sum[1];

            // Stage 3
            sum[3] <= sum[2];
        end
    end

    // Final Product Calculation with Pipelining
    // Fix: Ensure final product calculation aligns with pipeline stages
    reg [15:0] mul_out_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out_reg <= 0;
        end else if (mul_en_pipeline[3]) begin
            mul_out_reg <= sum[3];
        end
    end

    // Output Assignment
    // Fix: Ensure output assignment aligns with final pipeline stage
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0;
        end else if (mul_en_out) begin
            mul_out <= mul_out_reg;
        end else begin
            mul_out <= 0;
        end
    end

endmodule