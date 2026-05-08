// Step 1: Module Declaration and Parameter Definition
module conv3d #(
    parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output reg [DATA_W+3-1:0] voxel_out, // Fix: Declare voxel_out as reg
    output valid_out,
    output done
);

// Step 2: Input Buffering and Window Formation
reg [DATA_W-1:0] line_buf [H-1:0][W-1:0]; // Line buffers
reg [DATA_W-1:0] frame_buf [D-1:0][H-1:0][W-1:0]; // Frame buffers
reg [DATA_W-1:0] depth_buf [D-1:0][H-1:0][W-1:0]; // Depth buffers
reg [DATA_W-1:0] window_buf [K1-1:0][K2-1:0][K3-1:0]; // Window buffer

// Implementing the line buffers
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < H; i++) begin
            for (int j = 0; j < W; j++) begin
                line_buf[i][j] <= 'd0;
            end
        end
    end else if (valid_in) begin
        for (int i = 0; i < H-1; i++) begin
            for (int j = 0; j < W; j++) begin
                line_buf[i][j] <= line_buf[i+1][j];
            end
        end
        for (int j = 0; j < W; j++) begin
            line_buf[H-1][j] <= voxel_in;
        end
    end
end

// Implementing the frame buffers
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < D; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    frame_buf[i][j][k] <= 'd0;
                end
            end
        end
    end else if (valid_in) begin
        for (int i = 0; i < D-1; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    frame_buf[i][j][k] <= frame_buf[i+1][j][k];
                end
            end
        end
        for (int j = 0; j < H; j++) begin
            for (int k = 0; k < W; k++) begin
                frame_buf[D-1][j][k] <= line_buf[j][k];
            end
        end
    end
end

// Implementing the depth buffers
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < D; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    depth_buf[i][j][k] <= 'd0;
                end
            end
        end
    end else if (valid_in) begin
        for (int i = 0; i < D-1; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    depth_buf[i][j][k] <= depth_buf[i+1][j][k];
                end
            end
        end
        for (int j = 0; j < H; j++) begin
            for (int k = 0; k < W; k++) begin
                depth_buf[D-1][j][k] <= frame_buf[D-1][j][k];
            end
        end
    end
end

// Implementing the window formation
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    window_buf[i][j][k] <= 'd0;
                end
            end
        end
    end else if (valid_in) begin
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    window_buf[i][j][k] <= depth_buf[i][j][k];
                end
            end
        end
    end
end

// Step 3: Kernel Storage and Weight Multiplication
reg [DATA_W-1:0] kernel_weights [K1-1:0][K2-1:0][K3-1:0];

// Implementing the kernel storage
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    kernel_weights[i][j][k] <= 'd0;
                end
            end
        end
    end else begin
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    kernel_weights[i][j][k] <= kernel[i*K2*K3*DATA_W + j*K3*DATA_W + k*DATA_W +:DATA_W];
                end
            end
        end
    end
end

// Implementing the weight multiplication
reg [DATA_W+3-1:0] conv_result;
always @(posedge clk) begin
    if (rst) begin
        conv_result <= 'd0;
    end else begin
        conv_result <= 'd0;
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    conv_result <= conv_result + window_buf[i][j][k] * kernel_weights[i][j][k];
                end
            end
        end
    end
end

// Step 4: MAC Array and Accumulation
reg [DATA_W+3-1:0] acc;
always @(posedge clk) begin
    if (rst) begin
        acc <= 'd0;
    end else begin
        acc <= conv_result;
    end
end

// Step 5: Output Generation and Valid Signal Handling
reg valid_out_reg;
reg done_reg;
always @(posedge clk) begin
    if (rst) begin
        voxel_out <= 'd0; // Fix: Initialize voxel_out to 0
        valid_out_reg <= 1'b0;
        done_reg <= 1'b0;
    end else begin
        voxel_out <= acc[10:0]; // Fix: Assign the lower 11 bits of acc to voxel_out
        valid_out_reg <= valid_in;
        done_reg <= last_in;
    end
end

assign valid_out = valid_out_reg;
assign done = done_reg;

// Step 6: Pipeline and Clock Domain Crossing
// Assuming a single clock domain
// No clock domain crossing is required

// Step 7: Optional Extensions
// Not implemented in this example

// Step 8: Testing and Verification
// Not applicable in this design module
endmodule