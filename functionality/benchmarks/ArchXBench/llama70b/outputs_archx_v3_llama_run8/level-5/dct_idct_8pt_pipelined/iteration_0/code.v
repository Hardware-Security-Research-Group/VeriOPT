// Define the module and parameters (Step 1)
module dct1d_8_pipeline #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter OUT_W = 18
) (
    input clk,
    input rst,
    input [DATA_W-1:0] sample_in,
    input valid_in,
    input mode, // 0 = DCT, 1 = IDCT
    input [2:0] index,
    output [OUT_W-1:0] coeff_out,
    output valid_out,
    output [2:0] index_out
);

// Define the cosine coefficient ROM (Step 2)
reg [COEFF_W-1:0] cosine_coefficients_dct [7:0];
reg [COEFF_W-1:0] cosine_coefficients_idct [7:0];
always @(*) begin
    // Initialize the cosine coefficients for DCT
    cosine_coefficients_dct[0] = 16'd2048; // 1/sqrt(8)
    cosine_coefficients_dct[1] = 16'd1831; // cos(pi/16)
    cosine_coefficients_dct[2] = 16'd1638; // cos(2*pi/16)
    cosine_coefficients_dct[3] = 16'd1374; // cos(3*pi/16)
    cosine_coefficients_dct[4] = 16'd1071; // cos(4*pi/16)
    cosine_coefficients_dct[5] = 16'd728; // cos(5*pi/16)
    cosine_coefficients_dct[6] = 16'd390; // cos(6*pi/16)
    cosine_coefficients_dct[7] = 16'd0; // cos(7*pi/16)
    // Initialize the cosine coefficients for IDCT
    cosine_coefficients_idct[0] = 16'd2048; // 1/sqrt(8)
    cosine_coefficients_idct[1] = 16'd1831; // cos(pi/16)
    cosine_coefficients_idct[2] = 16'd1638; // cos(2*pi/16)
    cosine_coefficients_idct[3] = 16'd1374; // cos(3*pi/16)
    cosine_coefficients_idct[4] = 16'd1071; // cos(4*pi/16)
    cosine_coefficients_idct[5] = 16'd728; // cos(5*pi/16)
    cosine_coefficients_idct[6] = 16'd390; // cos(6*pi/16)
    cosine_coefficients_idct[7] = 16'd0; // cos(7*pi/16)
end

// Define the MAC array (Step 3)
reg [OUT_W-1:0] mac_out;
reg [OUT_W-1:0] coeff_reg [7:0];
always @(*) begin
    // Initialize the MAC array
    for (int i = 0; i < 8; i++) begin
        coeff_reg[i] = 0;
    end
end

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the MAC array
        for (int i = 0; i < 8; i++) begin
            coeff_reg[i] <= 0;
        end
    end else if (valid_in) begin
        // Perform the MAC operation
        for (int i = 0; i < 8; i++) begin
            if (mode) begin
                // IDCT mode
                coeff_reg[i] <= coeff_reg[i] + (sample_in * cosine_coefficients_idct[i]);
            end else begin
                // DCT mode
                coeff_reg[i] <= coeff_reg[i] + (sample_in * cosine_coefficients_dct[i]);
            end
        end
    end
end

// Implement the pipeline stages (Step 4)
reg [OUT_W-1:0] pipeline_reg [7:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the pipeline stages
        for (int i = 0; i < 8; i++) begin
            pipeline_reg[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the pipeline stages
        for (int i = 7; i > 0; i--) begin
            pipeline_reg[i] <= pipeline_reg[i-1];
        end
        pipeline_reg[0] <= coeff_reg[0];
    end
end

// Add scaling and saturation logic (Step 5)
reg [OUT_W-1:0] scaled_coeff;
always @(*) begin
    // Scale the output coefficient
    scaled_coeff = pipeline_reg[7];
    // Saturate the output coefficient
    if (scaled_coeff > (1 << (OUT_W-1)) - 1) begin
        scaled_coeff = (1 << (OUT_W-1)) - 1;
    end else if (scaled_coeff < -(1 << (OUT_W-1))) begin
        scaled_coeff = -(1 << (OUT_W-1));
    end
end

// Implement the mode-selectable operation (Step 6)
reg [OUT_W-1:0] final_coeff;
always @(*) begin
    if (mode) begin
        // IDCT mode
        final_coeff = scaled_coeff / 8;
    end else begin
        // DCT mode
        final_coeff = scaled_coeff;
    end
end

// Implement the output valid and index logic (Step 7)
reg valid_out_reg;
reg [2:0] index_out_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the output valid and index
        valid_out_reg <= 0;
        index_out_reg <= 0;
    end else if (valid_in) begin
        // Set the output valid and index
        valid_out_reg <= 1;
        index_out_reg <= index;
    end
end

// Assign the output signals
assign coeff_out = final_coeff;
assign valid_out = valid_out_reg;
assign index_out = index_out_reg;

endmodule