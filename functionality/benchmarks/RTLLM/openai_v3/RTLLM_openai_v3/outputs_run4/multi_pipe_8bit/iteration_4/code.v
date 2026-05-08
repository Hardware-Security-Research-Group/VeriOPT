module multi_pipe_8bit (
    input clk,              // Clock signal
    input rst_n,            // Active-low reset signal
    input mul_en_in,        // Input enable signal
    input [7:0] mul_a,      // 8-bit multiplicand
    input [7:0] mul_b,      // 8-bit multiplier
    output mul_en_out,      // Output enable signal
    output [15:0] mul_out   // 16-bit product output
);

    // Step 1: Registers and Wires
    reg [7:0] mul_a_reg;
    reg [7:0] mul_b_reg;
    reg [15:0] mul_out_reg;
    reg [7:0] mul_en_out_reg; // Further extended pipeline register for enable signal
    wire [15:0] temp[7:0];    // Partial products
    reg [15:0] sum[7:0];      // Partial sums

    // Step 2: Adjusted Input Control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_out_reg <= 8'd0;
        end else begin
            mul_en_out_reg <= {mul_en_out_reg[6:0], mul_en_in}; // Further extended pipeline for enable signal
        end
    end

    // Step 3: Output enable derived from the most significant bit of mul_en_out_reg
    assign mul_en_out = mul_en_out_reg[7]; // Adjusted for the new pipeline depth

    // Step 4: Input Registers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg <= 8'd0;
            mul_b_reg <= 8'd0;
        end else if (mul_en_in) begin
            mul_a_reg <= mul_a;
            mul_b_reg <= mul_b;
        end
    end

    // Step 5: Partial Product Generation
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : partial_products
            assign temp[i] = mul_b_reg[i] ? (mul_a_reg << i) : 16'd0;
        end
    endgenerate

    // Step 6: Partial Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum[0] <= 16'd0;
            sum[1] <= 16'd0;
            sum[2] <= 16'd0;
            sum[3] <= 16'd0;
            sum[4] <= 16'd0;
            sum[5] <= 16'd0;
            sum[6] <= 16'd0;
            sum[7] <= 16'd0;
        end else begin
            sum[0] <= temp[0];
            sum[1] <= sum[0] + temp[1];
            sum[2] <= sum[1] + temp[2];
            sum[3] <= sum[2] + temp[3];
            sum[4] <= sum[3] + temp[4];
            sum[5] <= sum[4] + temp[5];
            sum[6] <= sum[5] + temp[6];
            sum[7] <= sum[6] + temp[7];
        end
    end

    // Step 7: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out_reg <= 16'd0;
        end else begin
            mul_out_reg <= sum[7];
        end
    end

    // Step 8: Output Assignment
    assign mul_out = mul_en_out ? mul_out_reg : 16'd0; // Ensure output is only valid when enable is high

endmodule