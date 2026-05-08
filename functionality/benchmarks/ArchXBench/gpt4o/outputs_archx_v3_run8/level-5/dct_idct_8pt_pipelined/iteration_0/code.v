`timescale 1ns/1ns

// Helper Module: Cosine Coefficient ROM
module cosine_rom(
    input [2:0] index,
    output reg [COEFF_W-1:0] cosine_coeff
);
    parameter COEFF_W = 16;
    
    // Precomputed cosine coefficients for 8-point DCT/IDCT
    reg [COEFF_W-1:0] cos_rom [0:7];

    initial begin
        // Initialize cosine coefficients (example values)
        cos_rom[0] = 16'h4000; // cos(0)
        cos_rom[1] = 16'h3B21; // cos(1)
        cos_rom[2] = 16'h2D41; // cos(2)
        cos_rom[3] = 16'h187E; // cos(3)
        cos_rom[4] = 16'h0000; // cos(4)
        cos_rom[5] = 16'hE782; // cos(5)
        cos_rom[6] = 16'hD2BF; // cos(6)
        cos_rom[7] = 16'hC4DF; // cos(7)
    end

    // Output the cosine coefficient based on index
    always @(*) begin
        cosine_coeff = cos_rom[index];
    end
endmodule

// Main Module: Pipelined 8-point 1D DCT/IDCT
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
    output reg [OUT_W-1:0] coeff_out,
    output reg valid_out,
    output reg [2:0] index_out
);

    // Internal registers for pipeline
    reg [DATA_W-1:0] pipeline_regs [0:7];
    reg [OUT_W-1:0] mac_result;
    
    // Cosine coefficient from ROM
    wire [COEFF_W-1:0] cosine_coeff;

    // Instance of cosine ROM
    cosine_rom #(.COEFF_W(COEFF_W)) cos_rom_inst (
        .index(index),
        .cosine_coeff(cosine_coeff)
    );

    // Step 3: Input Handling and Pipeline Setup
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset pipeline registers and outputs
            pipeline_regs[0] <= 0;
            coeff_out <= 0;
            valid_out <= 0;
            index_out <= 0;
        end else if (valid_in) begin
            // Shift pipeline and latch inputs
            pipeline_regs[0] <= sample_in;
            index_out <= index;
            valid_out <= 1'b1;
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Structure
    always @(*) begin
        integer i;
        mac_result = 0;
        for (i = 0; i < 8; i = i + 1) begin
            mac_result = mac_result + (pipeline_regs[i] * cosine_coeff);
        end
        // Apply mode-based scaling for IDCT
        if (mode) begin
            mac_result = mac_result >> 3; // Scale down for IDCT
        end
    end

    // Step 5: Pipeline the Data Path
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            coeff_out <= 0;
        end else if (valid_out) begin
            coeff_out <= mac_result;
        end
    end

    // Step 6: Output Handling is integrated within the above always blocks

    // Step 7: Reset and Control Logic is integrated within the first always block

endmodule