module dct1d_8_pipeline #(
    parameter DATA_W = 12,    // Input sample width
    parameter COEFF_W = 16,   // Cosine coefficient width
    parameter OUT_W = 18      // Output width with growth
) (
    input clk,                // Clock signal
    input rst,                // Active-high reset
    input [DATA_W-1:0] sample_in, // Input fixed-point sample
    input valid_in,           // Input valid signal
    input mode,               // 0 = DCT, 1 = IDCT
    input [2:0] index,        // Input index (0–7)
    output reg [OUT_W-1:0] coeff_out, // Output fixed-point DCT/IDCT coefficient
    output reg valid_out,     // Output valid signal
    output reg [2:0] index_out // Output index (0–7)
);

    // Step 2: Precompute Cosine Coefficients
    reg [COEFF_W-1:0] cosine_coeffs [0:7];
    initial begin
        cosine_coeffs[0] = 16'h4000; // Example values, need to be calculated
        cosine_coeffs[1] = 16'h3B21;
        cosine_coeffs[2] = 16'h30FB;
        cosine_coeffs[3] = 16'h2120;
        cosine_coeffs[4] = 16'h0000;
        cosine_coeffs[5] = 16'hDED0;
        cosine_coeffs[6] = 16'hC0E5;
        cosine_coeffs[7] = 16'hA57E;
    end

    // Step 3: Input Handling and Synchronization
    reg [DATA_W-1:0] sample_reg;
    reg valid_reg;
    reg mode_reg;
    reg [2:0] index_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sample_reg <= 0;
            valid_reg <= 0;
            mode_reg <= 0;
            index_reg <= 0;
        end else begin
            sample_reg <= sample_in;
            valid_reg <= valid_in;
            mode_reg <= mode;
            index_reg <= index;
        end
    end

    // Step 4: Pipeline Structure and Multiply-Accumulate Operations
    reg [OUT_W-1:0] mac_pipeline [0:7];
    reg [OUT_W-1:0] pipeline_stage [0:7];
    integer i, j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1) begin
                mac_pipeline[i] <= 0;
                pipeline_stage[i] <= 0;
            end
        end else if (valid_reg) begin
            // Step 5: Multiply-Accumulate Operations
            for (i = 0; i < 8; i = i + 1) begin
                if (mode_reg == 0) // DCT Mode
                    pipeline_stage[i] <= sample_reg * cosine_coeffs[i];
                else // IDCT Mode
                    pipeline_stage[i] <= sample_reg * cosine_coeffs[i] >> 3; // Example scaling for IDCT
            end
            // Accumulate results
            for (j = 0; j < 8; j = j + 1) begin
                mac_pipeline[j] <= mac_pipeline[j] + pipeline_stage[j];
            end
        end
    end

    // Step 7: Output Generation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else if (valid_reg) begin
            coeff_out <= mac_pipeline[index_reg]; // Output the result of the MAC operation
            valid_out <= 1; // Output valid after pipeline latency
            index_out <= index_reg; // Pass through the index
        end
    end

endmodule