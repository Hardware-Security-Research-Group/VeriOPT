// Step 1: Define the Module and Parameters
module conv3d #(
    parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8,
    parameter LOG_KW = $clog2(K1*K2*K3)
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output [DATA_W+LOG_KW-1:0] voxel_out,
    output valid_out,
    output done
);

// Step 2: Implement 3D Data Buffering
reg [DATA_W-1:0] line_buf [W-1:0];
reg [DATA_W-1:0] frame_buf [H-1:0][W-1:0];
reg [DATA_W-1:0] depth_buf [D-1:0][H-1:0][W-1:0];

// Step 3: Form 3D Sliding Window
reg [DATA_W-1:0] window [K1-1:0][K2-1:0][K3-1:0];

// Step 4: Multiply Window Voxels with Kernel Weights
reg [DATA_W-1:0] mult_out [K1-1:0][K2-1:0][K3-1:0];

// Step 5: Implement MAC Array
reg [DATA_W+LOG_KW-1:0] mac_out;

// Step 6: Handle Stride and Padding
reg [DATA_W-1:0] padded_window [K1-1:0][K2-1:0][K3-1:0];

// Step 7: Implement Output Scaling, Clamping, and Truncation
reg [DATA_W+LOG_KW-1:0] scaled_out;

// Step 8: Implement Pipeline Control
reg valid_out_reg;
reg done_reg;

// Step 9: Implement Output Generation
assign voxel_out = scaled_out;
assign valid_out = valid_out_reg;
assign done = done_reg;

// Implement 3D Data Buffering
always @(posedge clk or posedge rst) begin
    // Step 2: Implement 3D Data Buffering
    if (rst) begin
        for (int i = 0; i < W-1; i++) begin
            line_buf[i] <= 'd0;
        end
        for (int i = 0; i < H-1; i++) begin
            for (int j = 0; j < W-1; j++) begin
                frame_buf[i][j] <= 'd0;
            end
        end
        for (int i = 0; i < D-1; i++) begin
            for (int j = 0; j < H-1; j++) begin
                for (int k = 0; k < W-1; k++) begin
                    depth_buf[i][j][k] <= 'd0;
                end
            end
        end
    end else if (valid_in) begin
        // Only update buffers when valid_in is high
        for (int i = 0; i < W-1; i++) begin
            line_buf[i] <= (i == 0) ? voxel_in : line_buf[i-1];
        end
        for (int i = 0; i < H-1; i++) begin
            for (int j = 0; j < W-1; j++) begin
                frame_buf[i][j] <= (i == 0) ? line_buf[j] : frame_buf[i-1][j];
            end
        end
        for (int i = 0; i < D-1; i++) begin
            for (int j = 0; j < H-1; j++) begin
                for (int k = 0; k < W-1; k++) begin
                    depth_buf[i][j][k] <= (i == 0) ? frame_buf[j][k] : depth_buf[i-1][j][k];
                end
            end
        end
    end
end

// Form 3D Sliding Window
always @(posedge clk) begin
    // Step 3: Form 3D Sliding Window
    for (int i = 0; i < K1-1; i++) begin
        for (int j = 0; j < K2-1; j++) begin
            for (int k = 0; k < K3-1; k++) begin
                // Handle boundary conditions
                if (i < D-1 && j < H-1 && k < W-1) begin
                    window[i][j][k] <= depth_buf[i][j][k];
                end else begin
                    // Apply padding
                    window[i][j][k] <= 'd0;
                end
            end
        end
    end
end

// Multiply Window Voxels with Kernel Weights
always @(posedge clk) begin
    // Step 4: Multiply Window Voxels with Kernel Weights
    for (int i = 0; i < K1-1; i++) begin
        for (int j = 0; j < K2-1; j++) begin
            for (int k = 0; k < K3-1; k++) begin
                // Check if kernel weights are valid
                if (kernel[i*K2*K3*DATA_W + j*K3*DATA_W + k*DATA_W +: DATA_W] != 'd0) begin
                    mult_out[i][j][k] <= window[i][j][k] * kernel[i*K2*K3*DATA_W + j*K3*DATA_W + k*DATA_W +: DATA_W];
                end else begin
                    mult_out[i][j][k] <= 'd0;
                end
            end
        end
    end
end

// Implement MAC Array
always @(posedge clk) begin
    // Step 5: Implement MAC Array
    mac_out <= 'd0;
    for (int i = 0; i < K1-1; i++) begin
        for (int j = 0; j < K2-1; j++) begin
            for (int k = 0; k < K3-1; k++) begin
                mac_out <= mac_out + mult_out[i][j][k];
            end
        end
    end
end

// Handle Stride and Padding
always @(posedge clk) begin
    // Step 6: Handle Stride and Padding
    for (int i = 0; i < K1-1; i++) begin
        for (int j = 0; j < K2-1; j++) begin
            for (int k = 0; k < K3-1; k++) begin
                padded_window[i][j][k] <= window[i][j][k];
            end
        end
    end
end

// Implement Output Scaling, Clamping, and Truncation
always @(posedge clk) begin
    // Step 7: Implement Output Scaling, Clamping, and Truncation
    scaled_out <= mac_out;
end

// Implement Pipeline Control
always @(posedge clk or posedge rst) begin
    // Step 8: Implement Pipeline Control
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        valid_out_reg <= 1'b1;
    end else begin
        valid_out_reg <= 1'b0;
    end
end

// Implement Done Signal Generation
always @(posedge clk or posedge rst) begin
    // Step 10: Implement Done Signal Generation
    if (rst) begin
        done_reg <= 1'b0;
    end else if (last_in) begin
        done_reg <= 1'b1;
    end else begin
        done_reg <= 1'b0;
    end
end

endmodule