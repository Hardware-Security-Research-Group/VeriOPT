// Define the parameters
parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8, // Bit-width of input/output voxels
    parameter LOG_KW = $clog2(K1*K2*K3); // Logarithm of the kernel width (FIX: Define LOG_KW parameter)

// Define the module
module conv3d (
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

// Define the internal registers and wires
reg [DATA_W-1:0] voxel_in_reg; // Input 3D voxel stream (flattened)
reg valid_in_reg; // Input valid signal
reg [K1*K2*K3*DATA_W-1:0] kernel_reg; // Flattened 3D kernel coefficients
reg last_in_reg; // End-of-volume marker
reg [DATA_W+LOG_KW-1:0] voxel_out_reg; // Output voxel after convolution
reg valid_out_reg; // Output valid signal
reg done_reg; // End-of-volume signal

// Implement the line buffer
reg [DATA_W-1:0] line_buffer [0:K2*W-1]; // Line buffer for rows
integer i, j, k;
always @(posedge clk or negedge rst) begin
    // Implement the line buffer logic
    if (!rst) begin
        for (i = 0; i < K2*W; i++) begin
            line_buffer[i] <= 0;
        end
    end else if (valid_in) begin // FIX: Only update line buffer when valid_in is high
        for (i = 0; i < K2*W-1; i++) begin
            line_buffer[i] <= line_buffer[i+1];
        end
        line_buffer[K2*W-1] <= voxel_in;
    end
end

// Implement the frame buffer
reg [DATA_W-1:0] frame_buffer [0:K1*D-1][0:K2*W-1]; // Frame buffer for slices
always @(posedge clk or negedge rst) begin
    // Implement the frame buffer logic
    if (!rst) begin
        for (i = 0; i < K1*D; i++) begin
            for (j = 0; j < K2*W; j++) begin
                frame_buffer[i][j] <= 0;
            end
        end
    end else if (valid_in) begin // FIX: Only update frame buffer when valid_in is high
        for (i = 0; i < K1*D-1; i++) begin
            for (j = 0; j < K2*W; j++) begin
                frame_buffer[i][j] <= frame_buffer[i+1][j];
            end
        end
        for (j = 0; j < K2*W; j++) begin
            frame_buffer[K1*D-1][j] <= line_buffer[j];
        end
    end
end

// Implement the depth buffer
reg [DATA_W-1:0] depth_buffer [0:K3*H-1][0:K1*D-1][0:K2*W-1]; // Depth buffer for temporal storage
always @(posedge clk or negedge rst) begin
    // Implement the depth buffer logic
    if (!rst) begin
        for (i = 0; i < K3*H; i++) begin
            for (j = 0; j < K1*D; j++) begin
                for (k = 0; k < K2*W; k++) begin
                    depth_buffer[i][j][k] <= 0;
                end
            end
        end
    end else if (valid_in) begin // FIX: Only update depth buffer when valid_in is high
        for (i = 0; i < K3*H-1; i++) begin
            for (j = 0; j < K1*D; j++) begin
                for (k = 0; k < K2*W; k++) begin
                    depth_buffer[i][j][k] <= depth_buffer[i+1][j][k];
                end
            end
        end
        for (j = 0; j < K1*D; j++) begin
            for (k = 0; k < K2*W; k++) begin
                depth_buffer[K3*H-1][j][k] <= frame_buffer[j][k];
            end
        end
    end
end

// Implement the 3D window formation
reg [DATA_W-1:0] window [0:K1-1][0:K2-1][0:K3-1]; // 3D sliding window of size K1×K2×K3
always @(posedge clk or negedge rst) begin
    // Implement the 3D window formation logic
    if (!rst) begin
        for (x = 0; x < K1; x++) begin
            for (y = 0; y < K2; y++) begin
                for (z = 0; z < K3; z++) begin
                    window[x][y][z] <= 0;
                end
            end
        end
    end else if (valid_in) begin
        for (x = 0; x < K1; x++) begin
            for (y = 0; y < K2; y++) begin
                for (z = 0; z < K3; z++) begin
                    window[x][y][z] <= depth_buffer[x][y][z];
                end
            end
        end
    end
end

// Implement the MAC array
reg [DATA_W+LOG_KW-1:0] mac_array; // Pipelined 3D MAC tree or parallel units per voxel
integer sum;
always @(posedge clk or negedge rst) begin
    // Implement the MAC array logic
    if (!rst) begin
        mac_array <= 0;
    end else if (valid_in) begin // FIX: Only update MAC array when valid_in is high
        sum = 0;
        for (x = 0; x < K1; x++) begin
            for (y = 0; y < K2; y++) begin
                for (z = 0; z < K3; z++) begin
                    sum += window[x][y][z] * kernel[x*K2*K3+y*K3+z];
                end
            end
        end
        mac_array <= sum;
    end
end

// Implement the output processing
always @(posedge clk or negedge rst) begin
    // Implement the output processing logic
    if (!rst) begin
        voxel_out_reg <= 0;
        valid_out_reg <= 0;
        done_reg <= 0;
    end else if (valid_in) begin
        voxel_out_reg <= mac_array;
        valid_out_reg <= 1;
        done_reg <= last_in;
    end
end

// Assign the outputs
assign voxel_out = voxel_out_reg;
assign valid_out = valid_out_reg;
assign done = done_reg;

endmodule