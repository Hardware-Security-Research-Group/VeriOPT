`timescale 1ns/1ps

// Helper module: Dual-port RAM for line/frame/depth buffering
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
) (
    input wire wclk,            // Write clock
    input wire wen,             // Write enable
    input wire [$clog2(DEPTH)-1:0] waddr, // Write address
    input wire [WIDTH-1:0] wdata,         // Write data
    input wire rclk,            // Read clock
    input wire ren,             // Read enable
    input wire [$clog2(DEPTH)-1:0] raddr, // Read address
    output reg [WIDTH-1:0] rdata // Read data
);
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    // Write process
    always @(posedge wclk) begin
        if (wen) 
            RAM_MEM[waddr] <= wdata;
    end
    
    // Read process
    always @(posedge rclk) begin
        if (ren)
            rdata <= RAM_MEM[raddr];
    end
endmodule

// Main module: 3D Convolution Streaming Accelerator
module conv3d #(
    parameter K1 = 3,  // Kernel depth
    parameter K2 = 3,  // Kernel height
    parameter K3 = 3,  // Kernel width
    parameter D = 8,   // Input volume depth
    parameter H = 64,  // Input height
    parameter W = 64,  // Input width
    parameter DATA_W = 8
) (
    input wire clk,
    input wire rst,
    input wire [DATA_W-1:0] voxel_in,
    input wire valid_in,
    input wire [K1*K2*K3*DATA_W-1:0] kernel,
    input wire last_in,
    output reg [DATA_W+3:0] voxel_out, // Assume LOG_KW = 3 for scaling
    output reg valid_out,
    output reg done
);

    // Internal signals
    reg [DATA_W-1:0] line_buffer [0:K2-1][0:W-1]; // Line buffer for rows
    reg [DATA_W-1:0] frame_buffer [0:K1-1][0:H-1][0:W-1]; // Frame buffer for slices
    reg [DATA_W*K1*K2*K3-1:0] window; // Flattened 3D window

    integer i, j, k;

    // Fix: Instantiate the dual_port_RAM for buffering
    wire [DATA_W-1:0] ram_rdata;
    dual_port_RAM #(
        .DEPTH(H*W),
        .WIDTH(DATA_W)
    ) buffer_ram (
        .wclk(clk),
        .wen(valid_in),
        .waddr(/* appropriate address */),
        .wdata(voxel_in),
        .rclk(clk),
        .ren(valid_in),
        .raddr(/* appropriate address */),
        .rdata(ram_rdata)
    );

    // Step 1: Module Declaration
    // Declared above

    // Step 2: Input Buffering with Fix
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic for buffers
            for (i = 0; i < K2; i = i + 1) begin
                for (j = 0; j < W; j = j + 1) begin
                    line_buffer[i][j] <= 0;
                end
            end
        end else if (valid_in) begin
            // Shift line buffer and insert new data
            for (i = K2-1; i > 0; i = i - 1) begin
                for (j = 0; j < W; j = j + 1) begin
                    line_buffer[i][j] <= line_buffer[i-1][j];
                end
            end
            line_buffer[0][W-1] <= voxel_in;  // Fix: Ensure voxel_in is used correctly
        end
    end

    // Step 3: 3D Sliding Window Formation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset frame buffer
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < H; j = j + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        frame_buffer[i][j][k] <= 0;
                    end
                end
            end
        end else if (valid_in) begin
            // Shift frame buffer and insert new data
            for (i = K1-1; i > 0; i = i - 1) begin
                for (j = 0; j < H; j = j + 1) begin
                    for (k = 0; k < W; k = k + 1) begin
                        frame_buffer[i][j][k] <= frame_buffer[i-1][j][k];
                    end
                end
            end
            for (j = 0; j < H; j = j + 1) begin
                for (k = 0; k < W; k = k + 1) begin
                    frame_buffer[0][j][k] <= line_buffer[j][k];
                end
            end
        end
    end

    // Step 4: Kernel Multiplier Array
    reg [DATA_W*K1*K2*K3-1:0] mult_result;
    always @(posedge clk) begin
        if (valid_in) begin
            for (i = 0; i < K1; i = i + 1) begin
                for (j = 0; j < K2; j = j + 1) begin
                    for (k = 0; k < K3; k = k + 1) begin
                        mult_result[(i*K2*K3 + j*K3 + k)*DATA_W +: DATA_W]
                            <= frame_buffer[i][j][k] * kernel[(i*K2*K3 + j*K3 + k)*DATA_W +: DATA_W];
                    end
                end
            end
        end
    end

    // Step 5: MAC Array
    reg [DATA_W+3:0] mac_accum;
    always @(posedge clk) begin
        if (valid_in) begin
            mac_accum <= 0;
            for (i = 0; i < K1*K2*K3; i = i + 1) begin
                mac_accum <= mac_accum + mult_result[i*DATA_W +: DATA_W];
            end
        end
    end

    // Step 6: Output Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            voxel_out <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            voxel_out <= mac_accum;
            valid_out <= valid_in;
            done <= last_in;
        end
    end
endmodule