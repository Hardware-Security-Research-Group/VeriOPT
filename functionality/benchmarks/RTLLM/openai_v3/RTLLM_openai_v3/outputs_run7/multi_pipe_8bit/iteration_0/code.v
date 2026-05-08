module multi_pipe_8bit (
    input clk,                // Clock signal
    input rst_n,              // Active-low reset signal
    input mul_en_in,          // Input enable signal for multiplication
    input [7:0] mul_a,        // 8-bit multiplicand
    input [7:0] mul_b,        // 8-bit multiplier
    output reg mul_en_out,    // Output enable signal
    output reg [15:0] mul_out // 16-bit product output
);

    // Step 1: Input Control
    reg mul_en_out_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_out_reg <= 0;
        end else begin
            mul_en_out_reg <= mul_en_in;
            mul_en_out <= mul_en_out_reg;
        end
    end

    // Step 2: Input Registers
    reg [7:0] mul_a_reg, mul_b_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg <= 0;
            mul_b_reg <= 0;
        end else if (mul_en_in) begin
            mul_a_reg <= mul_a;
            mul_b_reg <= mul_b;
        end
    end

    // Step 3: Partial Product Generation
    wire [15:0] temp [7:0];
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_partial_products
            assign temp[i] = (mul_b_reg[i]) ? (mul_a_reg << i) : 16'b0;
        end
    endgenerate

    // Step 4: Partial Sum Calculation
    reg [15:0] sum [3:0];
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum[0] <= 0;
            sum[1] <= 0;
            sum[2] <= 0;
            sum[3] <= 0;
        end else if (mul_en_in) begin
            sum[0] <= temp[0] + temp[1];
            sum[1] <= temp[2] + temp[3];
            sum[2] <= temp[4] + temp[5];
            sum[3] <= temp[6] + temp[7];
        end
    end

    // Step 5: Final Product Calculation
    reg [15:0] mul_out_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out_reg <= 0;
        end else if (mul_en_in) begin
            mul_out_reg <= sum[0] + sum[1] + sum[2] + sum[3];
        end
    end

    // Step 6: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0;
        end else if (mul_en_out_reg) begin
            mul_out <= mul_out_reg;
        end else begin
            mul_out <= 0;
        end
    end

endmodule