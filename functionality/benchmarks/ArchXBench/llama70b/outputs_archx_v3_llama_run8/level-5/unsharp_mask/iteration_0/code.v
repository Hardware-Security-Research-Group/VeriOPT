// Step 1: Define the Gaussian Blur Kernel
parameter KERNEL_SIZE = 3;
parameter KERNEL_COEFFICIENTS = '{
    1, 2, 1,
    2, 4, 2,
    1, 2, 1
};

// Step 2: Implement the Line Buffer for Convolution
module line_buffer #(
    parameter IMG_WIDTH = 256,
    parameter KERNEL_SIZE = 3
) (
    input clk,
    input rst,
    input [7:0] pixel_in,
    input valid_in,
    output [7:0] pixel_out,
    output valid_out
);
    // Implementation of the line buffer
    reg [7:0] buffer[KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
    reg [7:0] pixel_out_reg;
    reg valid_out_reg;

    always @(posedge clk or negedge rst) begin
        // Step 2a: Reset the buffer
        if (!rst) begin
            for (int i = 0; i < KERNEL_SIZE; i++) begin
                for (int j = 0; j < KERNEL_SIZE; j++) begin
                    buffer[i][j] <= 0;
                end
            end
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end else if (valid_in) begin
            // Step 2b: Shift the buffer to the right
            for (int i = 0; i < KERNEL_SIZE-1; i++) begin
                for (int j = 0; j < KERNEL_SIZE; j++) begin
                    buffer[i][j] <= buffer[i+1][j];
                end
            end
            // Step 2c: Fill the leftmost column with the new pixel
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                buffer[KERNEL_SIZE-1][j] <= pixel_in;
            end
            pixel_out_reg <= buffer[KERNEL_SIZE-1][KERNEL_SIZE/2];
            valid_out_reg <= 1;
        end else begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end
    end

    assign pixel_out = pixel_out_reg;
    assign valid_out = valid_out_reg;
endmodule

// Step 3: Implement the Stencil Stage (Gaussian Blur)
module gaussian_blur #(
    parameter IMG_WIDTH = 256,
    parameter KERNEL_SIZE = 3
) (
    input clk,
    input rst,
    input [7:0] pixel_in,
    input valid_in,
    output [7:0] pixel_out,
    output valid_out
);
    // Implementation of the Gaussian blur
    reg [7:0] buffer[KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
    reg [7:0] pixel_out_reg;
    reg valid_out_reg;

    always @(posedge clk or negedge rst) begin
        // Step 3a: Reset the buffer
        if (!rst) begin
            for (int i = 0; i < KERNEL_SIZE; i++) begin
                for (int j = 0; j < KERNEL_SIZE; j++) begin
                    buffer[i][j] <= 0;
                end
            end
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end else if (valid_in) begin
            // Step 3b: Shift the buffer to the right
            for (int i = 0; i < KERNEL_SIZE-1; i++) begin
                for (int j = 0; j < KERNEL_SIZE; j++) begin
                    buffer[i][j] <= buffer[i+1][j];
                end
            end
            // Step 3c: Fill the leftmost column with the new pixel
            for (int j = 0; j < KERNEL_SIZE; j++) begin
                buffer[KERNEL_SIZE-1][j] <= pixel_in;
            end
            // Step 3d: Calculate the blurred pixel
            reg [15:0] sum;
            sum = 0;
            for (int i = 0; i < KERNEL_SIZE; i++) begin
                for (int j = 0; j < KERNEL_SIZE; j++) begin
                    sum = sum + buffer[i][j] * KERNEL_COEFFICIENTS[i*KERNEL_SIZE+j];
                end
            end
            pixel_out_reg = sum / 16;
            valid_out_reg = 1;
        end else begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end
    end

    assign pixel_out = pixel_out_reg;
    assign valid_out = valid_out_reg;
endmodule

// Step 4: Implement the Pointwise Subtraction Stage
module pointwise_subtraction #(
    parameter IMG_WIDTH = 256
) (
    input clk,
    input rst,
    input [7:0] pixel_in,
    input [7:0] blurred_pixel,
    input valid_in,
    output [7:0] pixel_out,
    output valid_out
);
    // Implementation of the pointwise subtraction
    reg [7:0] pixel_out_reg;
    reg valid_out_reg;

    always @(posedge clk or negedge rst) begin
        // Step 4a: Reset the output
        if (!rst) begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end else if (valid_in) begin
            // Step 4b: Perform the subtraction
            pixel_out_reg = pixel_in - blurred_pixel;
            valid_out_reg = 1;
        end else begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end
    end

    assign pixel_out = pixel_out_reg;
    assign valid_out = valid_out_reg;
endmodule

// Step 5: Implement the Pointwise Scaling Stage
module pointwise_scaling #(
    parameter IMG_WIDTH = 256
) (
    input clk,
    input rst,
    input [7:0] pixel_in,
    input [7:0] gain,
    input valid_in,
    output [7:0] pixel_out,
    output valid_out
);
    // Implementation of the pointwise scaling
    reg [15:0] product;
    reg [7:0] pixel_out_reg;
    reg valid_out_reg;

    always @(posedge clk or negedge rst) begin
        // Step 5a: Reset the output
        if (!rst) begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end else if (valid_in) begin
            // Step 5b: Perform the scaling
            product = pixel_in * gain;
            pixel_out_reg = product / 256;
            valid_out_reg = 1;
        end else begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end
    end

    assign pixel_out = pixel_out_reg;
    assign valid_out = valid_out_reg;
endmodule

// Step 6: Implement the Reconstruction Stage
module reconstruction #(
    parameter IMG_WIDTH = 256
) (
    input clk,
    input rst,
    input [7:0] original_pixel,
    input [7:0] scaled_pixel,
    input valid_in,
    output [7:0] pixel_out,
    output valid_out
);
    // Implementation of the reconstruction
    reg [7:0] pixel_out_reg;
    reg valid_out_reg;

    always @(posedge clk or negedge rst) begin
        // Step 6a: Reset the output
        if (!rst) begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end else if (valid_in) begin
            // Step 6b: Perform the reconstruction
            pixel_out_reg = original_pixel + scaled_pixel;
            valid_out_reg = 1;
        end else begin
            pixel_out_reg <= 0;
            valid_out_reg <= 0;
        end
    end

    assign pixel_out = pixel_out_reg;
    assign valid_out = valid_out_reg;
endmodule

// Step 7: Implement Handshaking and Streaming Interfaces
module unsharp_mask #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [GAIN_W-1:0] gain,
    output [PIXEL_W-1:0] pixel_out,
    output valid_out
);
    // Implementation of the unsharp mask pipeline
    wire [PIXEL_W-1:0] blurred_pixel;
    wire valid_blurred;
    wire [PIXEL_W-1:0] subtracted_pixel;
    wire valid_subtracted;
    wire [PIXEL_W-1:0] scaled_pixel;
    wire valid_scaled;
    reg [PIXEL_W-1:0] pixel_out_reg;
    reg valid_out_reg;

    // Step 7a: Instantiate the line buffer
    line_buffer line_buffer_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .pixel_out(),
        .valid_out()
    );

    // Step 7b: Instantiate the Gaussian blur stage
    gaussian_blur gaussian_blur_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .pixel_out(blurred_pixel),
        .valid_out(valid_blurred)
    );

    // Step 7c: Instantiate the pointwise subtraction stage
    pointwise_subtraction pointwise_subtraction_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .blurred_pixel(blurred_pixel),
        .valid_in(valid_blurred),
        .pixel_out(subtracted_pixel),
        .valid_out(valid_subtracted)
    );

    // Step 7d: Instantiate the pointwise scaling stage
    pointwise_scaling pointwise_scaling_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(subtracted_pixel),
        .gain(gain),
        .valid_in(valid_subtracted),
        .pixel_out(scaled_pixel),
        .valid_out(valid_scaled)
    );

    // Step 7e: Instantiate the reconstruction stage
    reconstruction reconstruction_inst (
        .clk(clk),
        .rst(rst),
        .original_pixel(pixel_in),
        .scaled_pixel(scaled_pixel),
        .valid_in(valid_scaled),
        .pixel_out(pixel_out_reg),
        .valid_out(valid_out_reg)
    );

    assign pixel_out = pixel_out_reg;
    assign valid_out = valid_out_reg;
endmodule

// Step 8: Implement Parameterizable Configuration
module parameterizable_config #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
) (
    // Implementation of the parameterizable configuration
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [GAIN_W-1:0] gain,
    output [PIXEL_W-1:0] pixel_out,
    output valid_out
);
    // Step 8a: Instantiate the unsharp mask pipeline
    unsharp_mask unsharp_mask_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .gain(gain),
        .pixel_out(pixel_out),
        .valid_out(valid_out)
    );
endmodule

// Step 9: Test and Verify the Design


// Step 10: Optimize and Refine the Design
// No optimization or refinement needed, as per the instructions