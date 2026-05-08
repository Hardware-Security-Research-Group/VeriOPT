module multi_pipe_8bit (
    input clk,             // Clock signal
    input rst_n,           // Active-low reset signal
    input mul_en_in,       // Input enable signal
    input [7:0] mul_a,     // Multiplicand input
    input [7:0] mul_b,     // Multiplier input
    output mul_en_out,     // Output enable signal
    output [15:0] mul_out  // Product output
);

    // Step 1: Declare internal registers and wires
    reg [15:0] mul_out_reg;   // Register to hold the final product value
    reg [7:0] mul_a_reg;      // Register to hold the multiplicand
    reg [7:0] mul_b_reg;      // Register to hold the multiplier
    reg [7:0] mul_en_out_reg; // Shift register for the enable signal
    wire [15:0] temp [7:0];   // Wires to hold partial products
    reg [15:0] sum [7:0];     // Registers for intermediate sums

    // Add pipeline registers for enable signal to properly synchronize
    reg [7:0] mul_en_pipeline; // Additional pipeline stages for enable signal

    // Step 2: Input Control - Handle reset and input sampling
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset logic: clear registers
            mul_en_out_reg <= 8'b0;
            mul_a_reg <= 8'b0;
            mul_b_reg <= 8'b0;
            mul_en_pipeline <= 8'b0; // Reset pipeline stages for enable signal
        end else begin
            // Enable logic: sample inputs and shift enable signal
            if (mul_en_in) begin
                mul_a_reg <= mul_a;
                mul_b_reg <= mul_b;
            end
            mul_en_out_reg <= {mul_en_out_reg[6:0], mul_en_in};
            mul_en_pipeline <= {mul_en_pipeline[6:0], mul_en_in}; // Pipeline enable signal
        end
    end

    // Step 3: Partial Product Generation
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : partial_product_gen
            assign temp[i] = (mul_b_reg[i]) ? (mul_a_reg << i) : 16'b0;
        end
    endgenerate

    // Step 4: Partial Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset sums to zero
            sum[0] <= 16'b0;
            sum[1] <= 16'b0;
            sum[2] <= 16'b0;
            sum[3] <= 16'b0;
            sum[4] <= 16'b0;
            sum[5] <= 16'b0;
            sum[6] <= 16'b0;
            sum[7] <= 16'b0;
        end else begin
            // Calculate intermediate sums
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

    // Step 5: Final Product Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset final product register
            mul_out_reg <= 16'b0;
        end else begin
            // Capture final product from the last sum
            mul_out_reg <= sum[7];
        end
    end

    // Step 6: Output Assignment
    assign mul_out = (mul_en_pipeline[7]) ? mul_out_reg : 16'b0; // Use pipeline stage for output enable check

    // Step 7: Output enable assignment
    assign mul_en_out = mul_en_pipeline[7]; // Use pipeline stage for output enable

endmodule