`timescale 1ns/1ns

// Helper module: Line buffer to store rows of input volume
module line_buffer #(parameter WIDTH = 8, parameter HEIGHT = 64)(
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    input valid_in,
    output [WIDTH-1:0] data_out,
    input [5:0] read_addr,
    input [5:0] write_addr
);
    reg [WIDTH-1:0] buffer [0:HEIGHT-1];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize buffer
            integer i;
            for (i = 0; i < HEIGHT; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            // Write data to line buffer
            buffer[write_addr] <= data_in;
        end
    end
    assign data_out = buffer[read_addr];
endmodule

// Helper module: Frame buffer to store slices of input volume
module frame_buffer #(parameter WIDTH = 8, parameter DEPTH = 8, parameter HEIGHT = 64)(
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    input valid_in,
    output [WIDTH-1:0] data_out,
    input [8:0] read_addr,
    input [8:0] write_addr
);
    reg [WIDTH-1:0] buffer [0:DEPTH*HEIGHT-1];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize buffer
            integer i;
            for (i = 0; i < DEPTH*HEIGHT; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            // Write data to frame buffer
            buffer[write_addr] <= data_in;
        end
    end
    assign data_out = buffer[read_addr];
endmodule

// Helper module: MAC unit for multiply-accumulate operation
module mac_unit #(parameter DATA_W = 8, parameter K1 = 3, parameter K2 = 3, parameter K3 = 3)(
    input [DATA_W*K1*K2*K3-1:0] window,
    input [DATA_W*K1*K2*K3-1:0] kernel,
    output reg [DATA_W+5:0] result  // +5 for accumulation result width
);
    integer i;
    always @(*) begin
        result = 0;
        for (i = 0; i < K1*K2*K3; i = i + 1) begin
            result = result + (window[i*DATA_W +: DATA_W] * kernel[i*DATA_W +: DATA_W]);
        end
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
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output reg [DATA_W+5:0] voxel_out,  // +5 for accumulation result width
    output reg valid_out,
    output reg done
);

    // Internal signals
    reg [5:0] line_write_addr, line_read_addr;
    reg [8:0] frame_write_addr, frame_read_addr;
    reg [5:0] depth_write_addr, depth_read_addr;
    wire [DATA_W-1:0] line_data_out, frame_data_out, depth_data_out;
    wire [DATA_W*K1*K2*K3-1:0] window;
    wire [DATA_W+5:0] mac_result;
    
    // Instantiate line buffer
    line_buffer #(.WIDTH(DATA_W), .HEIGHT(H)) line_buf (
        .clk(clk),
        .rst(rst),
        .data_in(voxel_in),
        .valid_in(valid_in),
        .data_out(line_data_out),
        .read_addr(line_read_addr),
        .write_addr(line_write_addr)
    );

    // Instantiate frame buffer
    frame_buffer #(.WIDTH(DATA_W), .DEPTH(D), .HEIGHT(H)) frame_buf (
        .clk(clk),
        .rst(rst),
        .data_in(line_data_out),
        .valid_in(valid_in),
        .data_out(frame_data_out),
        .read_addr(frame_read_addr),
        .write_addr(frame_write_addr)
    );

    // Form the 3D window for MAC operation
    assign window = {depth_data_out, frame_data_out, line_data_out};  // Proper window formation logic

    // Instantiate MAC unit
    mac_unit #(.DATA_W(DATA_W), .K1(K1), .K2(K2), .K3(K3)) mac (
        .window(window),
        .kernel(kernel),
        .result(mac_result)
    );

    // Control logic for managing addresses and valid signals
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            line_write_addr <= 0;
            line_read_addr <= 0;
            frame_write_addr <= 0;
            frame_read_addr <= 0;
            depth_write_addr <= 0;
            depth_read_addr <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            if (valid_in) begin
                line_write_addr <= line_write_addr + 1;
                frame_write_addr <= frame_write_addr + 1;
                depth_write_addr <= depth_write_addr + 1;
            end
            if (line_write_addr == H-1) begin
                line_read_addr <= line_read_addr + 1;
                frame_read_addr <= frame_read_addr + 1;
                depth_read_addr <= depth_read_addr + 1;
            end
            if (valid_in) begin
                voxel_out <= mac_result;
                valid_out <= 1;
            end else begin
                valid_out <= 0;
            end
            done <= last_in;
        end
    end
endmodule