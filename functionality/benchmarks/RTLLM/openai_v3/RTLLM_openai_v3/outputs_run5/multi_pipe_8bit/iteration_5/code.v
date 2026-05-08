module multi_pipe_8bit (
    input wire clk,
    input wire rst_n,
    input wire mul_en_in,
    input wire [7:0] mul_a,
    input wire [7:0] mul_b,
    output wire mul_en_out,
    output wire [15:0] mul_out
);

    // Declare registers and wires
    reg [4:0] mul_en_out_reg; // Adjusted register size for pipeline stages
    reg [7:0] mul_a_reg [0:4]; // Pipelined registers for multiplicand
    reg [7:0] mul_b_reg [0:4]; // Pipelined registers for multiplier
    wire [15:0] temp [0:7];    // Wires to hold partial products
    reg [15:0] sum [0:7];      // Registers to store partial sums
    reg [15:0] mul_out_reg;    // Register to store the final product

    // Step 2: Input Control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_out_reg <= 5'b00000; // Reset all pipeline stages
        end else begin
            mul_en_out_reg <= {mul_en_out_reg[3:0], mul_en_in}; // Shift enable through pipeline
        end
    end

    // Step 3: Input Registers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg[0] <= 8'b0;
            mul_b_reg[0] <= 8'b0;
        end else if (mul_en_in) begin
            mul_a_reg[0] <= mul_a;
            mul_b_reg[0] <= mul_b;
        end
    end

    // Pipeline stages for input registers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg[1] <= 8'b0;
            mul_b_reg[1] <= 8'b0;
            mul_a_reg[2] <= 8'b0;
            mul_b_reg[2] <= 8'b0;
            mul_a_reg[3] <= 8'b0;
            mul_b_reg[3] <= 8'b0;
            mul_a_reg[4] <= 8'b0;
            mul_b_reg[4] <= 8'b0;
        end else begin
            mul_a_reg[1] <= mul_a_reg[0];
            mul_b_reg[1] <= mul_b_reg[0];
            mul_a_reg[2] <= mul_a_reg[1];
            mul_b_reg[2] <= mul_b_reg[1];
            mul_a_reg[3] <= mul_a_reg[2];
            mul_b_reg[3] <= mul_b_reg[2];
            mul_a_reg[4] <= mul_a_reg[3];
            mul_b_reg[4] <= mul_b_reg[3];
        end
    end

    // Step 4: Partial Product Generation
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_partial_products
            assign temp[i] = mul_b_reg[4][i] ? (mul_a_reg[4] << i) : 16'b0; // Use pipelined registers
        end
    endgenerate

    // Step 5: Partial Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum[0] <= 16'b0;
            sum[1] <= 16'b0;
            sum[2] <= 16'b0;
            sum[3] <= 16'b0;
            sum[4] <= 16'b0;
            sum[5] <= 16'b0;
            sum[6] <= 16'b0;
            sum[7] <= 16'b0;
        end else begin
            sum[0] <= temp[0];
            sum[1] <= temp[1] + sum[0];
            sum[2] <= temp[2] + sum[1];
            sum[3] <= temp[3] + sum[2];
            sum[4] <= temp[4] + sum[3];
            sum[5] <= temp[5] + sum[4];
            sum[6] <= temp[6] + sum[5];
            sum[7] <= temp[7] + sum[6];
        end
    end

    // Step 6: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out_reg <= 16'b0;
        end else begin
            mul_out_reg <= sum[7]; // Final product calculation
        end
    end

    // Step 7: Output Assignment
    assign mul_en_out = mul_en_out_reg[4]; // Adjusted for pipeline stages
    assign mul_out = mul_en_out ? mul_out_reg : 16'b0; // Output product

endmodule