module multi_pipe_8bit (
    input clk,             // Clock signal
    input rst_n,           // Active-low reset signal
    input mul_en_in,       // Input enable signal
    input [7:0] mul_a,     // 8-bit multiplicand
    input [7:0] mul_b,     // 8-bit multiplier
    output reg mul_en_out, // Output enable signal
    output reg [15:0] mul_out // 16-bit product output
);

    // Internal registers and wires
    reg [7:0] mul_a_reg, mul_b_reg;  // Registers for inputs
    reg [15:0] mul_out_reg;          // Register for product
    reg [8:0] mul_en_out_reg;        // Register for pipelining enable
    wire [15:0] temp[7:0];           // Wires for partial products
    reg [15:0] sum[6:0];             // Registers for intermediate sums

    // Fix: Adjust pipeline enable signal propagation with correct latency
    reg [9:0] mul_en_pipeline; // Adjusted shift register for tracking pipeline stage
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_pipeline <= 10'b0; // Reset pipeline stage tracking
        end else begin
            mul_en_pipeline <= {mul_en_pipeline[8:0], mul_en_in}; // Shift enable signal through pipeline stages
        end
    end

    // Fix: Properly align mul_en_out with mul_out
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_en_out <= 1'b0; // Reset output enable
        end else begin
            mul_en_out <= mul_en_pipeline[9]; // Output last pipelined enable signal
        end
    end

    // Step 2: Input Registers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_a_reg <= 8'b0;
            mul_b_reg <= 8'b0;
        end else if (mul_en_in) begin
            mul_a_reg <= mul_a; // Store multiplicand
            mul_b_reg <= mul_b; // Store multiplier
        end
    end

    // Step 3: Partial Product Generation
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_partial_products
            assign temp[i] = mul_b_reg[i] ? (mul_a_reg << i) : 16'b0; // Generate partial products
        end
    endgenerate

    // Step 4: Partial Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum[0] <= 16'b0;
            sum[1] <= 16'b0;
            sum[2] <= 16'b0;
            sum[3] <= 16'b0;
            sum[4] <= 16'b0;
            sum[5] <= 16'b0;
            sum[6] <= 16'b0;
        end else begin
            sum[0] <= temp[0] + temp[1];
            sum[1] <= temp[2] + temp[3];
            sum[2] <= temp[4] + temp[5];
            sum[3] <= temp[6] + temp[7];
            sum[4] <= sum[0] + sum[1];
            sum[5] <= sum[2] + sum[3];
            sum[6] <= sum[4] + sum[5];
        end
    end

    // Step 5: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out_reg <= 16'b0;
        end else begin
            mul_out_reg <= sum[6]; // Assign the final sum to the output register
        end
    end

    // Step 6: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mul_out <= 16'b0;
        end else if (mul_en_out) begin
            mul_out <= mul_out_reg; // Output the final product if enabled
        end else begin
            mul_out <= 16'b0; // Otherwise, output zero
        end
    end

endmodule