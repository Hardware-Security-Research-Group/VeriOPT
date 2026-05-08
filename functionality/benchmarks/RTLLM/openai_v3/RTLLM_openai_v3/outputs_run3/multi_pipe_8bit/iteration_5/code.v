`timescale 1ns/1ns

// Step 1: Define the module and ports
module multi_pipe_8bit (
    input clk,                   // Clock signal
    input rst_n,                 // Active-low reset signal
    input mul_en_in,             // Input enable signal
    input [7:0] mul_a,           // 8-bit multiplicand
    input [7:0] mul_b,           // 8-bit multiplier
    output reg mul_en_out,       // Output enable signal
    output reg [15:0] mul_out    // 16-bit product output
);

    // Step 2: Define registers for input storage
    reg [7:0] mul_a_reg, mul_b_reg;
    
    // Fix: Adjust mul_en_out_reg to match the number of pipeline stages
    reg [5:0] mul_en_out_reg;  // Adjusted to match the number of pipeline stages

    // Step 3: Define wires for partial products
    wire [15:0] temp [7:0];

    // Step 4: Define registers for partial sums
    reg [15:0] sum_reg [7:0];

    // Step 5: Define register for final product
    reg [15:0] mul_out_reg;

    // Fix: Add pipeline registers for managing intermediate sums
    reg [15:0] pipeline_reg1, pipeline_reg2, pipeline_reg3, pipeline_reg4;

    // Step 6: Input Control Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_out_reg <= 6'b0;  // Fix: Reset all bits to 0
        end else begin
            mul_en_out_reg <= {mul_en_out_reg[4:0], mul_en_in};  // Fix: Shift in new enable signal
        end
    end

    // Step 7: Input Register Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg <= 0;
            mul_b_reg <= 0;
        end else if (mul_en_in) begin
            mul_a_reg <= mul_a;
            mul_b_reg <= mul_b;
        end
    end

    // Step 8: Partial Product Generation
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : partial_products
            assign temp[i] = (mul_b_reg[i]) ? (mul_a_reg << i) : 16'b0;
        end
    endgenerate

    // Step 9: Partial Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_reg[0] <= 0;
            sum_reg[1] <= 0;
            sum_reg[2] <= 0;
            sum_reg[3] <= 0;
            sum_reg[4] <= 0;
            sum_reg[5] <= 0;
            sum_reg[6] <= 0;
            sum_reg[7] <= 0;
        end else begin
            sum_reg[0] <= temp[0];
            sum_reg[1] <= temp[1] + sum_reg[0];
            sum_reg[2] <= temp[2] + sum_reg[1];
            sum_reg[3] <= temp[3] + sum_reg[2];
            sum_reg[4] <= temp[4] + sum_reg[3];
            sum_reg[5] <= temp[5] + sum_reg[4];
            sum_reg[6] <= temp[6] + sum_reg[5];
            sum_reg[7] <= temp[7] + sum_reg[6];
        end
    end

    // Step 10: Final Product Calculation with Additional Pipeline Stages
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pipeline_reg1 <= 0;
            pipeline_reg2 <= 0;
            pipeline_reg3 <= 0;
            pipeline_reg4 <= 0;
            mul_out_reg <= 0;
        end else begin
            pipeline_reg1 <= sum_reg[7];    // First pipeline stage
            pipeline_reg2 <= pipeline_reg1; // Second pipeline stage
            pipeline_reg3 <= pipeline_reg2; // Third pipeline stage
            pipeline_reg4 <= pipeline_reg3; // Fourth pipeline stage
            mul_out_reg <= pipeline_reg4;   // Final result
        end
    end

    // Step 11: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 0;
            mul_en_out <= 0;
        end else if (mul_en_out_reg[5]) begin  // Fix: Use MSB of mul_en_out_reg
            mul_out <= mul_out_reg;
            mul_en_out <= 1;
        end else begin
            mul_out <= 0;
            mul_en_out <= 0;
        end
    end

endmodule