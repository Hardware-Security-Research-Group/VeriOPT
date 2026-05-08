`timescale 1ns/1ns

// Define the module and parameters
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

// Implement the cosine coefficient ROM or generation
reg [COEFF_W-1:0] cosine_coefficients [7:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize cosine coefficients
        cosine_coefficients[0] <= 16'd2048; // 1 / sqrt(8)
        cosine_coefficients[1] <= 16'd1826; // cos(pi/16)
        cosine_coefficients[2] <= 16'd1609; // cos(2*pi/16)
        cosine_coefficients[3] <= 16'd1366; // cos(3*pi/16)
        cosine_coefficients[4] <= 16'd1143; // cos(4*pi/16)
        cosine_coefficients[5] <= 16'd910; // cos(5*pi/16)
        cosine_coefficients[6] <= 16'd682; // cos(6*pi/16)
        cosine_coefficients[7] <= 16'd455; // cos(7*pi/16)
    end
end

// Design the multiply-accumulate (MAC) array or matrix-multiply core
// Fix: Correctly implement the MAC array to perform the multiplication and accumulation operations
reg [OUT_W-1:0] mac_out;
reg [OUT_W-1:0] mac_accum;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        mac_accum <= 0;
    end else if (valid_in) begin
        // Perform MAC operation
        mac_out <= sample_in * cosine_coefficients[index];
        // Fix: Accumulate the MAC output
        mac_accum <= (mac_accum == 0) ? mac_out : mac_accum + mac_out;
    end
end

// Implement the shared datapath for DCT and IDCT
// Fix: Correctly implement the shared datapath logic to perform the DCT/IDCT operation
reg [OUT_W-1:0] shared_datapath_out;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        shared_datapath_out <= 0;
    end else if (valid_in) begin
        // Perform DCT or IDCT operation
        if (mode) begin
            // IDCT
            // Fix: Scale down the result for IDCT
            shared_datapath_out <= (mac_accum / 8);
        end else begin
            // DCT
            shared_datapath_out <= mac_accum;
        end
    end
end

// Implement the pipeline stages
// Fix: Correctly connect the pipeline stages to perform the necessary computations
reg [OUT_W-1:0] stage1_out;
reg [OUT_W-1:0] stage2_out;
reg [OUT_W-1:0] stage3_out;
reg [OUT_W-1:0] stage4_out;
reg [OUT_W-1:0] stage5_out;
reg [OUT_W-1:0] stage6_out;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        stage1_out <= 0;
        stage2_out <= 0;
        stage3_out <= 0;
        stage4_out <= 0;
        stage5_out <= 0;
        stage6_out <= 0;
    end else begin
        // Fix: Propagate the data through the pipeline stages
        stage1_out <= shared_datapath_out;
        stage2_out <= stage1_out;
        stage3_out <= stage2_out;
        stage4_out <= stage3_out;
        stage5_out <= stage4_out;
        stage6_out <= stage5_out;
    end
end

// Handle mode selection and scaling
// Fix: Correctly handle mode selection and scaling
reg [OUT_W-1:0] scaled_out;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        scaled_out <= 0;
    end else if (valid_in) begin
        // Perform mode selection and scaling
        if (mode) begin
            // IDCT
            // Fix: Scale down the result for IDCT
            scaled_out <= stage6_out / 8;
        end else begin
            // DCT
            scaled_out <= stage6_out;
        end
    end
end

// Implement the output logic
assign coeff_out = scaled_out;
assign valid_out = valid_in;
assign index_out = index;

endmodule