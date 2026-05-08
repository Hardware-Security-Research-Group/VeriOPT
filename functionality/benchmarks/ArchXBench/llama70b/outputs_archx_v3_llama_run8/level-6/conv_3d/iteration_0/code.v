// Step 1: Define the Module and Parameters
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
    output [DATA_W+3-1:0] voxel_out,
    output valid_out,
    output done
);

// Step 2: Implement 3D Buffering
// Implement line buffers to store rows of the input volume
reg [DATA_W-1:0] line_buffer [H-1:0][W-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize line buffers with zeros
        for (int i = 0; i < H; i++) begin
            for (int j = 0; j < W; j++) begin
                line_buffer[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Shift line buffers
        for (int i = H-1; i > 0; i--) begin
            for (int j = W-1; j >= 0; j--) begin
                line_buffer[i][j] <= line_buffer[i-1][j];
            end
        end
        for (int j = W-1; j >= 0; j--) begin
            line_buffer[0][j] <= voxel_in;
        end
    end
end

// Implement frame buffers to store slices of the input volume
reg [DATA_W-1:0] frame_buffer [D-1:0][H-1:0][W-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize frame buffers with zeros
        for (int i = 0; i < D; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    frame_buffer[i][j][k] <= 0;
                end
            end
        end
    end else if (valid_in) begin
        // Shift frame buffers
        for (int i = D-1; i > 0; i--) begin
            for (int j = H-1; j >= 0; j--) begin
                for (int k = W-1; k >= 0; k--) begin
                    frame_buffer[i][j][k] <= frame_buffer[i-1][j][k];
                end
            end
        end
        for (int j = H-1; j >= 0; j--) begin
            for (int k = W-1; k >= 0; k--) begin
                frame_buffer[0][j][k] <= line_buffer[j][k];
            end
        end
    end
end

// Step 3: Form 3D Sliding Window
// Form a 3D sliding window of size K1xK2xK3 from the buffered data
reg [DATA_W-1:0] window [K1-1:0][K2-1:0][K3-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize window with zeros
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    window[i][j][k] <= 0;
                end
            end
        end
    end else if (valid_in) begin
        // Shift window
        for (int i = K1-1; i > 0; i--) begin
            for (int j = K2-1; j > 0; j--) begin
                for (int k = K3-1; k > 0; k--) begin
                    window[i][j][k] <= window[i-1][j][k];
                end
            end
        end
        for (int j = K2-1; j > 0; j--) begin
            for (int k = K3-1; k > 0; k--) begin
                window[0][j][k] <= window[0][j-1][k];
            end
        end
        for (int k = K3-1; k > 0; k--) begin
            window[0][0][k] <= window[0][0][k-1];
        end
        window[0][0][0] <= frame_buffer[0][0][0];
    end
end

// Step 4: Multiply Voxel with Kernel Weight
// Multiply each voxel in the window with the corresponding kernel weight
reg [DATA_W-1:0] products [K1-1:0][K2-1:0][K3-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize products with zeros
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    products[i][j][k] <= 0;
                end
            end
        end
    end else if (valid_in) begin
        // Multiply voxel with kernel weight
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    products[i][j][k] <= window[i][j][k] * kernel[i*K2*K3*DATA_W + j*K3*DATA_W + k*DATA_W +:DATA_W];
                end
            end
        end
    end
end

// Step 5: Implement MAC Array
// Implement a MAC array to accumulate the products
reg [DATA_W+3-1:0] sum;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sum <= 0;
    end else if (valid_in) begin
        sum <= 0;
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    sum <= sum + products[i][j][k];
                end
            end
        end
    end
end

// Step 6: Implement Stride and Padding
// Implement stride and padding
reg [DATA_W-1:0] padded_voxel [H-1:0][W-1:0];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize padded voxel with zeros
        for (int i = 0; i < H; i++) begin
            for (int j = 0; j < W; j++) begin
                padded_voxel[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Pad voxel with zeros
        for (int i = 0; i < H; i++) begin
            for (int j = 0; j < W; j++) begin
                if (i < K1/2 || j < K2/2 || i >= H-K1/2 || j >= W-K2/2) begin
                    padded_voxel[i][j] <= 0;
                end else begin
                    padded_voxel[i][j] <= line_buffer[i][j];
                end
            end
        end
    end
end

// Step 7: Implement Output Scaling and Clamping
// Implement output scaling and clamping
reg [DATA_W+3-1:0] scaled_sum;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        scaled_sum <= 0;
    end else if (valid_in) begin
        scaled_sum <= sum;
        if (scaled_sum > (1 << (DATA_W+3-1)) - 1) begin
            scaled_sum <= (1 << (DATA_W+3-1)) - 1;
        end else if (scaled_sum < 0) begin
            scaled_sum <= 0;
        end
    end
end

// Step 8: Implement Pipeline
// Implement pipeline stages
reg valid_out_reg;
reg done_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out_reg <= 0;
        done_reg <= 0;
    end else begin
        valid_out_reg <= valid_in;
        done_reg <= last_in;
    end
end

// Output assignments
assign voxel_out = scaled_sum;
assign valid_out = valid_out_reg;
assign done = done_reg;

endmodule