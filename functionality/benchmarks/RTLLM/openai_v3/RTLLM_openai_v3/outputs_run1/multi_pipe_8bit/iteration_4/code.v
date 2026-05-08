`timescale 1ns/1ns

// Module: multi_pipe_8bit
module multi_pipe_8bit (
    input clk,               // Clock signal
    input rst_n,             // Active-low reset signal
    input mul_en_in,         // Input enable signal
    input [7:0] mul_a,       // Multiplicand input
    input [7:0] mul_b,       // Multiplier input
    output reg mul_en_out,   // Output enable signal
    output reg [15:0] mul_out // Product output
);

    // Step 2: Input Control Logic
    reg mul_en_out_reg [3:0]; // Extended pipeline for enable signal
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_out_reg[0] <= 0; // Reset condition for stage 1
            mul_en_out_reg[1] <= 0; // Reset condition for stage 2
            mul_en_out_reg[2] <= 0; // Reset condition for stage 3
            mul_en_out_reg[3] <= 0; // Reset condition for stage 4
        end else begin
            mul_en_out_reg[0] <= mul_en_in; // Pipeline stage 1
            mul_en_out_reg[1] <= mul_en_out_reg[0]; // Pipeline stage 2
            mul_en_out_reg[2] <= mul_en_out_reg[1]; // Pipeline stage 3
            mul_en_out_reg[3] <= mul_en_out_reg[2]; // Pipeline stage 4
        end
    end

    // Assign mul_en_out from the last pipeline stage
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            mul_en_out <= 0;  // Reset condition
        else
            mul_en_out <= mul_en_out_reg[3];
    end

    // Step 3: Input Registers
    reg [7:0] mul_a_reg, mul_b_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg <= 0;  // Reset condition
            mul_b_reg <= 0;  // Reset condition
        end else if (mul_en_in) begin
            mul_a_reg <= mul_a;  // Store multiplicand
            mul_b_reg <= mul_b;  // Store multiplier
        end
    end

    // Step 4: Partial Product Generation
    wire [15:0] temp [7:0];
    generate
        genvar i;
        for (i = 0; i < 8; i = i + 1) begin : partial_product
            assign temp[i] = mul_b_reg[i] ? (mul_a_reg << i) : 16'b0;
        end
    endgenerate

    // Step 5: Partial Sum Calculation
    reg [15:0] sum [3:0];
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum[0] <= 0;  // Reset condition
            sum[1] <= 0;  // Reset condition
            sum[2] <= 0;  // Reset condition
            sum[3] <= 0;  // Reset condition
        end else begin
            sum[0] <= temp[0] + temp[1];  // Sum partial products 0 and 1
            sum[1] <= temp[2] + temp[3];  // Sum partial products 2 and 3
            sum[2] <= temp[4] + temp[5];  // Sum partial products 4 and 5
            sum[3] <= temp[6] + temp[7];  // Sum partial products 6 and 7
        end
    end

    // Step 6: Final Product Calculation
    reg [15:0] mul_out_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            mul_out_reg <= 0;  // Reset condition
        else
            mul_out_reg <= sum[0] + sum[1] + sum[2] + sum[3];  // Sum all partial sums
    end

    // Step 7: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            mul_out <= 0;  // Reset condition
        else if (mul_en_out)
            mul_out <= mul_out_reg;  // Assign final product
        else
            mul_out <= 0;
    end

endmodule