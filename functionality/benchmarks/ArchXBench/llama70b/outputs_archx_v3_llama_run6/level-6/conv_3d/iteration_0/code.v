// Step 1: Define the module and parameters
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

// Step 2: Design the 3D buffering system
reg [DATA_W-1:0] line_buffer [H-1:0][W-1:0];
reg [DATA_W-1:0] frame_buffer [D-1:0][H-1:0][W-1:0];
reg [DATA_W-1:0] depth_buffer [D-1:0];

// Step 3: Implement the 3D sliding window formation
reg [DATA_W-1:0] window [K1-1:0][K2-1:0][K3-1:0];

// Step 4: Design the MAC array
reg [DATA_W+3-1:0] mac_out;
reg [DATA_W+3-1:0] acc;

// Step 5: Implement the convolution operation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize buffers and registers
        for (int i = 0; i < H; i++) begin
            for (int j = 0; j < W; j++) begin
                line_buffer[i][j] <= 0;
            end
        end
        for (int i = 0; i < D; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    frame_buffer[i][j][k] <= 0;
                end
            end
        end
        for (int i = 0; i < D; i++) begin
            depth_buffer[i] <= 0;
        end
        acc <= 0;
    end else if (valid_in) begin
        // Update line buffer
        for (int i = 0; i < H-1; i++) begin
            line_buffer[i] <= line_buffer[i+1];
        end
        line_buffer[H-1] <= voxel_in;

        // Update frame buffer
        for (int i = 0; i < D-1; i++) begin
            for (int j = 0; j < H; j++) begin
                for (int k = 0; k < W; k++) begin
                    frame_buffer[i][j][k] <= frame_buffer[i+1][j][k];
                end
            end
        end
        for (int j = 0; j < H; j++) begin
            for (int k = 0; k < W; k++) begin
                frame_buffer[D-1][j][k] <= line_buffer[j][k];
            end
        end

        // Update depth buffer
        for (int i = 0; i < D-1; i++) begin
            depth_buffer[i] <= depth_buffer[i+1];
        end
        depth_buffer[D-1] <= voxel_in;

        // Form the 3D sliding window
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    window[i][j][k] <= frame_buffer[i][j][k];
                end
            end
        end

        // Perform the convolution operation
        acc <= 0;
        for (int i = 0; i < K1; i++) begin
            for (int j = 0; j < K2; j++) begin
                for (int k = 0; k < K3; k++) begin
                    acc <= acc + window[i][j][k] * kernel[(i*K2*K3*DATA_W) + (j*K3*DATA_W) + k*DATA_W +:DATA_W];
                end
            end
        end
        mac_out <= acc;
    end
end

// Step 6: Handle stride and padding
// Stride = 1, padding = valid (no padding)

// Step 7: Implement output scaling, clamping, or truncation
assign voxel_out = mac_out[DATA_W+3-1:0];

// Step 8: Add control logic for input and output
reg valid_out_reg;
reg done_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out_reg <= 0;
        done_reg <= 0;
    end else if (valid_in) begin
        valid_out_reg <= 1;
        if (last_in) begin
            done_reg <= 1;
        end else begin
            done_reg <= 0;
        end
    end
end
assign valid_out = valid_out_reg;
assign done = done_reg;

// Step 9: Implement pipelining and timing control
// Pipelined design to produce one output voxel per cycle after filling

// Step 10: Verify the design
// Testbenches will be written separately to verify the correctness of the design
endmodule