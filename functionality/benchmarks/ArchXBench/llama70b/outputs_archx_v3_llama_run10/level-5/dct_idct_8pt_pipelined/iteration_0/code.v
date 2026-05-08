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

// Step 2: Determine the cosine coefficient generation method
// Using a precomputed cosine coefficient ROM
reg [COEFF_W-1:0] cosine_coefficients [0:7];
always @(posedge clk) begin
    // Initialize the cosine coefficients
    if (rst) begin
        for (int i = 0; i < 8; i++) begin
            cosine_coefficients[i] <= $signed($cos((i * $pi) / 8) * 2**15);
        end
    end
end

// Step 3: Implement the DCT/IDCT computation
// Using a matrix-multiply core
reg [DATA_W-1:0] sample_buffer [0:7];
always @(posedge clk) begin
    // Store the input sample in the buffer
    if (valid_in) begin
        sample_buffer[index] <= sample_in;
    end
end

reg [OUT_W-1:0] dct_coefficients [0:7];
always @(posedge clk) begin
    // Compute the DCT coefficients
    if (mode == 0) begin // DCT
        for (int i = 0; i < 8; i++) begin
            dct_coefficients[i] <= $signed(0);
            for (int j = 0; j < 8; j++) begin
                dct_coefficients[i] <= dct_coefficients[i] + $signed(sample_buffer[j] * cosine_coefficients[(i * (j + 0.5)) % 8]);
            end
            dct_coefficients[i] <= dct_coefficients[i] / 8;
        end
    end else begin // IDCT
        for (int i = 0; i < 8; i++) begin
            dct_coefficients[i] <= $signed(0);
            for (int j = 0; j < 8; j++) begin
                dct_coefficients[i] <= dct_coefficients[i] + $signed(cosine_coefficients[(i * (j + 0.5)) % 8] * sample_buffer[j]);
            end
            dct_coefficients[i] <= dct_coefficients[i] / 8; // Scaling for IDCT
        end
    end
end

// Step 4: Design the pipeline architecture
// Using a pipelined architecture with 6 stages
reg [OUT_W-1:0] pipeline_buffer [0:5];
always @(posedge clk) begin
    // Pipeline the DCT coefficients
    if (rst) begin
        for (int i = 0; i < 6; i++) begin
            pipeline_buffer[i] <= $signed(0);
        end
    end else begin
        pipeline_buffer[0] <= dct_coefficients[index];
        for (int i = 1; i < 6; i++) begin
            pipeline_buffer[i] <= pipeline_buffer[i-1];
        end
    end
end

// Step 5: Implement the sign/mirror logic and scaling
// Using combinational logic
reg [OUT_W-1:0] scaled_coefficient;
always @(*) begin
    // Apply the sign/mirror logic and scaling
    if (mode == 0) begin // DCT
        scaled_coefficient = $signed(pipeline_buffer[5] * 2**15);
    end else begin // IDCT
        scaled_coefficient = $signed(pipeline_buffer[5] / 8); // Scaling for IDCT
    end
    // Sign/mirror logic
    if (index == 0) begin
        scaled_coefficient = $signed(scaled_coefficient / 2);
    end else if (index == 4) begin
        scaled_coefficient = $signed(-scaled_coefficient / 2);
    end
end

// Step 6: Implement the output clamping and saturation
// Using combinational logic
reg [OUT_W-1:0] clamped_coefficient;
always @(*) begin
    // Clamp the output to prevent overflow
    if (scaled_coefficient > 2**OUT_W - 1) begin
        clamped_coefficient = 2**OUT_W - 1;
    end else if (scaled_coefficient < -2**OUT_W) begin
        clamped_coefficient = -2**OUT_W;
    end else begin
        clamped_coefficient = scaled_coefficient;
    end
end

// Step 7: Define the control logic and finite state machine (FSM)
// Using a simple FSM
reg valid_out_reg;
reg [2:0] index_out_reg;
always @(posedge clk) begin
    // Generate the output valid signal
    if (rst) begin
        valid_out_reg <= 0;
        index_out_reg <= 0;
    end else begin
        valid_out_reg <= valid_in;
        index_out_reg <= index;
    end
end

assign coeff_out = clamped_coefficient;
assign valid_out = valid_out_reg;
assign index_out = index_out_reg;

endmodule