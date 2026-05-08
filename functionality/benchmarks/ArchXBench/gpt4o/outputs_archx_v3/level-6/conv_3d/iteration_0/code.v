`timescale 1ns/1ns

module line_buffer #(
    parameter K1 = 3,
    parameter K2 = 3,
    parameter K3 = 3,
    parameter D = 8,
    parameter H = 64,
    parameter W = 64,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    output [DATA_W-1:0] voxel_out
);

    reg [DATA_W-1:0] line_buffer_reg [H-1:0];

    // Implementation step: Line buffering
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < H; i++) begin
                line_buffer_reg[i] <= 0;
            end
        end else if (valid_in) begin
            for (int i = 0; i < H-1; i++) begin
                line_buffer_reg[i] <= line_buffer_reg[i+1];
            end
            line_buffer_reg[H-1] <= voxel_in;
        end
    end

    assign voxel_out = line_buffer_reg[0];

endmodule

module frame_buffer #(
    parameter K1 = 3,
    parameter K2 = 3,
    parameter K3 = 3,
    parameter D = 8,
    parameter H = 64,
    parameter W = 64,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    output [DATA_W-1:0] voxel_out
);

    reg [DATA_W-1:0] frame_buffer_reg [W-1:0];

    // Implementation step: Frame buffering
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < W; i++) begin
                frame_buffer_reg[i] <= 0;
            end
        end else if (valid_in) begin
            for (int i = 0; i < W-1; i++) begin
                frame_buffer_reg[i] <= frame_buffer_reg[i+1];
            end
            frame_buffer_reg[W-1] <= voxel_in;
        end
    end

    assign voxel_out = frame_buffer_reg[0];

endmodule

module depth_buffer #(
    parameter K1 = 3,
    parameter K2 = 3,
    parameter K3 = 3,
    parameter D = 8,
    parameter H = 64,
    parameter W = 64,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    output [DATA_W-1:0] voxel_out
);

    reg [DATA_W-1:0] depth_buffer_reg [D-1:0];

    // Implementation step: Depth buffering
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < D; i++) begin
                depth_buffer_reg[i] <= 0;
            end
        end else if (valid_in) begin
            for (int i = 0; i < D-1; i++) begin
                depth_buffer_reg[i] <= depth_buffer_reg[i+1];
            end
            depth_buffer_reg[D-1] <= voxel_in;
        end
    end

    assign voxel_out = depth_buffer_reg[0];

endmodule

module mac_tree #(
    parameter K1 = 3,
    parameter K2 = 3,
    parameter K3 = 3,
    parameter D = 8,
    parameter H = 64,
    parameter W = 64,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    output [DATA_W+K1*K2*K3-1:0] voxel_out
);

    reg [DATA_W+K1*K2*K3-1:0] mac_tree_reg;

    // Implementation step: MAC tree
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mac_tree_reg <= 0;
        end else begin
            mac_tree_reg <= voxel_in * kernel;
        end
    end

    assign voxel_out = mac_tree_reg;

endmodule

module conv3d #(
    parameter K1 = 3,
    parameter K2 = 3,
    parameter K3 = 3,
    parameter D = 8,
    parameter H = 64,
    parameter W = 64,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output [DATA_W+K1*K2*K3-1:0] voxel_out,
    output valid_out,
    output done
);

    reg [DATA_W-1:0] line_buffer_out;
    reg [DATA_W-1:0] frame_buffer_out;
    reg [DATA_W-1:0] depth_buffer_out;
    reg [DATA_W+K1*K2*K3-1:0] mac_tree_out;

    // Implementation step: Input buffering
    line_buffer #(.K1(K1), .K2(K2), .K3(K3), .D(D), .H(H), .W(W), .DATA_W(DATA_W)) line_buffer_inst (
        .clk(clk),
        .rst(rst),
        .voxel_in(voxel_in),
        .valid_in(valid_in),
        .voxel_out(line_buffer_out)
    );

    frame_buffer #(.K1(K1), .K2(K2), .K3(K3), .D(D), .H(H), .W(W), .DATA_W(DATA_W)) frame_buffer_inst (
        .clk(clk),
        .rst(rst),
        .voxel_in(line_buffer_out),
        .valid_in(valid_in),
        .voxel_out(frame_buffer_out)
    );

    depth_buffer #(.K1(K1), .K2(K2), .K3(K3), .D(D), .H(H), .W(W), .DATA_W(DATA_W)) depth_buffer_inst (
        .clk(clk),
        .rst(rst),
        .voxel_in(frame_buffer_out),
        .valid_in(valid_in),
        .voxel_out(depth_buffer_out)
    );

    // Implementation step: Window formation
    // Implementation step: MAC array
    mac_tree #(.K1(K1), .K2(K2), .K3(K3), .D(D), .H(H), .W(W), .DATA_W(DATA_W)) mac_tree_inst (
        .clk(clk),
        .rst(rst),
        .voxel_in(depth_buffer_out),
        .kernel(kernel),
        .voxel_out(mac_tree_out)
    );

    // Implementation step: Output generation
    reg valid_out_reg;
    reg done_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_reg <= 0;
            done_reg <= 0;
        end else begin
            if (last_in) begin
                done_reg <= 1;
            end else begin
                done_reg <= 0;
            end
            valid_out_reg <= valid_in;
        end
    end

    assign voxel_out = mac_tree_out;
    assign valid_out = valid_out_reg;
    assign done = done_reg;

endmodule