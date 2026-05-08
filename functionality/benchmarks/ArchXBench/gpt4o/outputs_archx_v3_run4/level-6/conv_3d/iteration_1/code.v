// Module: Line Buffer
module line_buffer #(
    parameter WIDTH = 8,
    parameter LENGTH = 64
) (
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    input valid_in,
    output reg [WIDTH*LENGTH-1:0] line_out
);
    reg [WIDTH-1:0] buffer [0:LENGTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset buffer
            for (i = 0; i < LENGTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift buffer and insert new data
            buffer[0] <= data_in;
            for (i = 1; i < LENGTH; i = i + 1) begin
                buffer[i] <= buffer[i-1];
            end
        end
    end

    // Manually construct the output to avoid non-constant part-select
    always @* begin
        line_out = {buffer[63], buffer[62], buffer[61], buffer[60], 
                    buffer[59], buffer[58], buffer[57], buffer[56], 
                    buffer[55], buffer[54], buffer[53], buffer[52], 
                    buffer[51], buffer[50], buffer[49], buffer[48], 
                    buffer[47], buffer[46], buffer[45], buffer[44], 
                    buffer[43], buffer[42], buffer[41], buffer[40], 
                    buffer[39], buffer[38], buffer[37], buffer[36], 
                    buffer[35], buffer[34], buffer[33], buffer[32], 
                    buffer[31], buffer[30], buffer[29], buffer[28], 
                    buffer[27], buffer[26], buffer[25], buffer[24], 
                    buffer[23], buffer[22], buffer[21], buffer[20], 
                    buffer[19], buffer[18], buffer[17], buffer[16], 
                    buffer[15], buffer[14], buffer[13], buffer[12], 
                    buffer[11], buffer[10], buffer[9], buffer[8], 
                    buffer[7], buffer[6], buffer[5], buffer[4], 
                    buffer[3], buffer[2], buffer[1], buffer[0]};
    end
endmodule

// Module: Frame Buffer
module frame_buffer #(
    parameter WIDTH = 8,
    parameter HEIGHT = 64,
    parameter LINE_LENGTH = 64
) (
    input clk,
    input rst,
    input [WIDTH*LINE_LENGTH-1:0] line_in,
    input valid_in,
    output reg [WIDTH*LINE_LENGTH*HEIGHT-1:0] frame_out
);
    reg [WIDTH*LINE_LENGTH-1:0] buffer [0:HEIGHT-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset buffer
            for (i = 0; i < HEIGHT; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift buffer and insert new line
            buffer[0] <= line_in;
            for (i = 1; i < HEIGHT; i = i + 1) begin
                buffer[i] <= buffer[i-1];
            end
        end
    end

    // Manually construct the output to avoid non-constant part-select
    always @* begin
        frame_out = {buffer[63], buffer[62], buffer[61], buffer[60],
                     buffer[59], buffer[58], buffer[57], buffer[56],
                     buffer[55], buffer[54], buffer[53], buffer[52],
                     buffer[51], buffer[50], buffer[49], buffer[48],
                     buffer[47], buffer[46], buffer[45], buffer[44],
                     buffer[43], buffer[42], buffer[41], buffer[40],
                     buffer[39], buffer[38], buffer[37], buffer[36],
                     buffer[35], buffer[34], buffer[33], buffer[32],
                     buffer[31], buffer[30], buffer[29], buffer[28],
                     buffer[27], buffer[26], buffer[25], buffer[24],
                     buffer[23], buffer[22], buffer[21], buffer[20],
                     buffer[19], buffer[18], buffer[17], buffer[16],
                     buffer[15], buffer[14], buffer[13], buffer[12],
                     buffer[11], buffer[10], buffer[9], buffer[8],
                     buffer[7], buffer[6], buffer[5], buffer[4],
                     buffer[3], buffer[2], buffer[1], buffer[0]};
    end
endmodule

// Module: Depth Buffer
module depth_buffer #(
    parameter WIDTH = 8,
    parameter DEPTH = 8,
    parameter FRAME_SIZE = 64*64
) (
    input clk,
    input rst,
    input [WIDTH*FRAME_SIZE-1:0] frame_in,
    input valid_in,
    output reg [WIDTH*FRAME_SIZE*DEPTH-1:0] depth_out
);
    reg [WIDTH*FRAME_SIZE-1:0] buffer [0:DEPTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset buffer
            for (i = 0; i < DEPTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift buffer and insert new frame
            buffer[0] <= frame_in;
            for (i = 1; i < DEPTH; i = i + 1) begin
                buffer[i] <= buffer[i-1];
            end
        end
    end

    // Manually construct the output to avoid non-constant part-select
    always @* begin
        depth_out = {buffer[7], buffer[6], buffer[5], buffer[4],
                     buffer[3], buffer[2], buffer[1], buffer[0]};
    end
endmodule

// Module: 3D Convolution Accelerator
module conv3d #(
    parameter K1 = 3,            // Kernel depth
    parameter K2 = 3,            // Kernel height
    parameter K3 = 3,            // Kernel width
    parameter D = 8,             // Input volume depth
    parameter H = 64,            // Input height
    parameter W = 64,            // Input width
    parameter DATA_W = 8         // Data width
) (
    input clk,
    input rst,
    input [DATA_W-1:0] voxel_in,
    input valid_in,
    input [K1*K2*K3*DATA_W-1:0] kernel,
    input last_in,
    output reg [DATA_W+4-1:0] voxel_out,
    output reg valid_out,
    output reg done
);

    // Buffer the input data in 3D
    wire [DATA_W*W-1:0] line_buffer_out;
    wire [DATA_W*W*H-1:0] frame_buffer_out;
    wire [DATA_W*W*H*D-1:0] depth_buffer_out;

    line_buffer #(.WIDTH(DATA_W), .LENGTH(W)) lb (
        .clk(clk),
        .rst(rst),
        .data_in(voxel_in),
        .valid_in(valid_in),
        .line_out(line_buffer_out)
    );

    frame_buffer #(.WIDTH(DATA_W), .HEIGHT(H), .LINE_LENGTH(W)) fb (
        .clk(clk),
        .rst(rst),
        .line_in(line_buffer_out),
        .valid_in(valid_in),
        .frame_out(frame_buffer_out)
    );

    depth_buffer #(.WIDTH(DATA_W), .DEPTH(D), .FRAME_SIZE(W*H)) db (
        .clk(clk),
        .rst(rst),
        .frame_in(frame_buffer_out),
        .valid_in(valid_in),
        .depth_out(depth_buffer_out)
    );

    // Sliding window and MAC operations
    reg [K1*K2*K3*DATA_W-1:0] window;
    reg [DATA_W+4-1:0] mac_result;
    reg [3:0] voxel_counter;
    reg [3:0] valid_pipeline;
    reg done_flag;

    // Manually unroll the MAC operation to avoid non-constant part-select
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mac_result <= 0;
            valid_pipeline <= 0;
            voxel_counter <= 0;
            done_flag <= 0;
        end else if (valid_in) begin
            // Form the 3D sliding window
            window = {depth_buffer_out[(K1*K2*K3-1)*DATA_W+:DATA_W], 
                      depth_buffer_out[(K1*K2*K3-2)*DATA_W+:DATA_W], 
                      depth_buffer_out[(K1*K2*K3-3)*DATA_W+:DATA_W],
                      depth_buffer_out[(K1*K2*K3-4)*DATA_W+:DATA_W],
                      depth_buffer_out[(K1*K2*K3-5)*DATA_W+:DATA_W], 
                      depth_buffer_out[(K1*K2*K3-6)*DATA_W+:DATA_W],
                      depth_buffer_out[(K1*K2*K3-7)*DATA_W+:DATA_W],
                      depth_buffer_out[(K1*K2*K3-8)*DATA_W+:DATA_W],
                      depth_buffer_out[(K1*K2*K3-9)*DATA_W+:DATA_W]};

            // Perform MAC operation
            mac_result <= (window[DATA_W*1-1:DATA_W*0] * kernel[DATA_W*1-1:DATA_W*0]) +
                          (window[DATA_W*2-1:DATA_W*1] * kernel[DATA_W*2-1:DATA_W*1]) +
                          (window[DATA_W*3-1:DATA_W*2] * kernel[DATA_W*3-1:DATA_W*2]) +
                          (window[DATA_W*4-1:DATA_W*3] * kernel[DATA_W*4-1:DATA_W*3]) +
                          (window[DATA_W*5-1:DATA_W*4] * kernel[DATA_W*5-1:DATA_W*4]) +
                          (window[DATA_W*6-1:DATA_W*5] * kernel[DATA_W*6-1:DATA_W*5]) +
                          (window[DATA_W*7-1:DATA_W*6] * kernel[DATA_W*7-1:DATA_W*6]) +
                          (window[DATA_W*8-1:DATA_W*7] * kernel[DATA_W*8-1:DATA_W*7]) +
                          (window[DATA_W*9-1:DATA_W*8] * kernel[DATA_W*9-1:DATA_W*8]);

            // Manage valid signal pipeline
            valid_pipeline <= {valid_pipeline[2:0], valid_in};

            // Manage voxel counter and done flag
            if (last_in) begin
                voxel_counter <= voxel_counter + 1;
                if (voxel_counter == D*H*W) begin
                    done_flag <= 1;
                end
            end
        end
    end

    // Output logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            voxel_out <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            voxel_out <= mac_result;
            valid_out <= valid_pipeline[3];
            done <= done_flag;
        end
    end

endmodule