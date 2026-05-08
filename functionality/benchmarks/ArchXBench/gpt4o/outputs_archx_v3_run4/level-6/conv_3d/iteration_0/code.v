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

    // Concatenate buffer into a single output
    always @* begin
        for (i = 0; i < LENGTH; i = i + 1) begin
            line_out[WIDTH*(i+1)-1:WIDTH*i] = buffer[i];
        end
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

    // Concatenate buffer into a single output
    always @* begin
        for (i = 0; i < HEIGHT; i = i + 1) begin
            frame_out[WIDTH*LINE_LENGTH*(i+1)-1:WIDTH*LINE_LENGTH*i] = buffer[i];
        end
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

    // Concatenate buffer into a single output
    always @* begin
        for (i = 0; i < DEPTH; i = i + 1) begin
            depth_out[WIDTH*FRAME_SIZE*(i+1)-1:WIDTH*FRAME_SIZE*i] = buffer[i];
        end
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

    integer k;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mac_result <= 0;
            valid_pipeline <= 0;
            voxel_counter <= 0;
            done_flag <= 0;
        end else if (valid_in) begin
            // Form the 3D sliding window
            for (k = 0; k < K1*K2*K3; k = k + 1) begin
                window[DATA_W*(k+1)-1:DATA_W*k] <= depth_buffer_out[DATA_W*(k+1)-1:DATA_W*k];
            end
            
            // Perform MAC operation
            mac_result <= 0;
            for (k = 0; k < K1*K2*K3; k = k + 1) begin
                mac_result <= mac_result + window[DATA_W*(k+1)-1:DATA_W*k] * kernel[DATA_W*(k+1)-1:DATA_W*k];
            end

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