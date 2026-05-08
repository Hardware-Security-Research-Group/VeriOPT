// Step 1: Define the module and its parameters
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

// Step 2: Implement the precomputed cosine coefficient ROM or generate with shift-add approximations
// Using a ROM for simplicity
reg [COEFF_W-1:0] cosine_coefficients [0:7];
always @(posedge clk) begin
    // Initialize the cosine coefficients
    if (!rst) begin
        cosine_coefficients[0] <= 16'd16; // 1.0
        cosine_coefficients[1] <= 16'd14; // 0.9808
        cosine_coefficients[2] <= 16'd8; // 0.7071
        cosine_coefficients[3] <= 16'd3; // 0.2588
        cosine_coefficients[4] <= 16'd-3; // -0.2588
        cosine_coefficients[5] <= 16'd-8; // -0.7071
        cosine_coefficients[6] <= 16'd-14; // -0.9808
        cosine_coefficients[7] <= 16'd-16; // -1.0
    end
end

// Step 3: Design the multiply-accumulate structure (MAC array) or matrix-multiply core
// Using a shared datapath for DCT and IDCT
reg [OUT_W-1:0] accumulator;
always @(posedge clk) begin
    if (!rst) begin
        accumulator <= 0;
    end else if (valid_in) begin
        // Multiply-accumulate operation
        if (mode == 0) begin // DCT
            accumulator <= accumulator + (sample_in * cosine_coefficients[index]);
        end else begin // IDCT
            accumulator <= accumulator + (sample_in * cosine_coefficients[index]);
        end
    end
end

// Step 4: Implement the pipeline stages
// Using 8 pipeline stages for the 8-point DCT/IDCT
reg [OUT_W-1:0] pipeline_stages [0:7];
always @(posedge clk) begin
    if (!rst) begin
        for (int i = 0; i < 8; i++) begin
            pipeline_stages[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the pipeline stages
        for (int i = 7; i > 0; i--) begin
            pipeline_stages[i] <= pipeline_stages[i-1];
        end
        // First pipeline stage
        pipeline_stages[0] <= accumulator;
    end
end

// Step 5: Implement the mode-selectable operation (DCT or IDCT)
// Using sign/mirror logic and scaling for IDCT mode
reg [OUT_W-1:0] output_coefficient;
always @(posedge clk) begin
    if (!rst) begin
        output_coefficient <= 0;
    end else if (valid_in) begin
        if (mode == 0) begin // DCT
            output_coefficient <= pipeline_stages[7];
        end else begin // IDCT
            output_coefficient <= pipeline_stages[7] / 8; // Scale down for IDCT
        end
    end
end

// Step 6: Implement the output logic
assign coeff_out = output_coefficient;
assign valid_out = valid_in;

// Step 7: Implement the index logic
assign index_out = index;

endmodule