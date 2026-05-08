module line_buffer #(parameter WIDTH = 8, parameter LENGTH = 64) (
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out
);
    reg [WIDTH-1:0] buffer [0:LENGTH-1];
    integer i;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the buffer contents
            for (i = 0; i < LENGTH; i = i + 1) begin
                buffer[i] <= 0;
            end
            data_out <= 0;
        end else begin
            // Shift the buffer and capture new input
            data_out <= buffer[LENGTH-1];
            for (i = LENGTH-1; i > 0; i = i - 1) begin
                buffer[i] <= buffer[i-1];
            end
            buffer[0] <= data_in;
        end
    end
endmodule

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
    output reg [DATA_W+$clog2(K1*K2*K3)-1:0] voxel_out,
    output reg valid_out,
    output reg done
);
    // Step 2: Buffer Initialization
    reg [DATA_W-1:0] line_buffers [0:K2-1][0:W-1];
    reg [DATA_W-1:0] frame_buffers [0:K1-1][0:H-1][0:W-1];
    integer i, j, k;

    // Step 3: 3D Sliding Window Formation
    reg [DATA_W-1:0] window [0:K1-1][0:K2-1][0:K3-1];
    
    // Step 4: Convolution Calculation
    reg [DATA_W+$clog2(K1*K2*K3)-1:0] mac_result;
    reg [DATA_W-1:0] voxel;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            valid_out <= 0;
            done <= 0;
            voxel_out <= 0;
            // Clear the buffers
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        window[i][j][k] <= 0;
                    end
                end
            end
        end else if (valid_in) begin
            // Shift in new data into buffers
            for (i = K1-1; i > 0; i = i - 1) begin
                for (j = 0; j < H; j = j + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        frame_buffers[i][j][k] <= frame_buffers[i-1][j][k];
                    end
                end
            end
            for (j = K2-1; j > 0; j = j - 1) begin
                for (k = 0; k < W; k = k + 1) begin
                    line_buffers[j][k] <= line_buffers[j-1][k];
                end
            end
            for (k = W-1; k > 0; k = k - 1) begin
                line_buffers[0][k] <= line_buffers[0][k-1];
            end
            line_buffers[0][0] <= voxel_in; // New voxel input

            // Form the window from the buffers
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        window[i][j][k] <= frame_buffers[i][j][k];
                    end
                end
            end

            // Perform convolution
            mac_result = 0;
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        voxel = window[i][j][k];
                        mac_result = mac_result + voxel * kernel[(i*K2*K3 + j*K3 + k) * DATA_W +: DATA_W];
                    end
                end
            end

            // Step 5: Output Logic
            voxel_out <= mac_result;
            valid_out <= 1;
            done <= last_in;
        end else begin
            valid_out <= 0;
        end
    end
endmodule