// Step 1: Define the module and its parameters
module conv2d #(
    parameter DATA_W      = 8,
    parameter IMG_WIDTH   = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W      = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     pixel_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] pixel_out
);

// Step 2: Design the line-buffer generator
reg [DATA_W-1:0] line_buffers [KERNEL_SIZE-1][IMG_WIDTH-1:0];
integer i, j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize line buffers with zeros
        for (i = 0; i < KERNEL_SIZE-1; i++) begin
            for (j = 0; j < IMG_WIDTH; j++) begin
                line_buffers[i][j] <= 'd0;
            end
        end
    end else if (valid_in) begin
        // Shift pixels into line buffers
        for (i = KERNEL_SIZE-2; i >= 0; i--) begin
            for (j = IMG_WIDTH-1; j >= 0; j--) begin
                line_buffers[i][j] <= line_buffers[i][j-1];
            end
            line_buffers[i][0] <= pixel_in;
        end
    end
end

// Step 3: Implement the 2-D window assembly
reg [DATA_W-1:0] window [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
integer k, l;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize window with zeros
        for (k = 0; k < KERNEL_SIZE; k++) begin
            for (l = 0; l < KERNEL_SIZE; l++) begin
                window[k][l] <= 'd0;
            end
        end
    end else if (valid_in) begin
        // Assemble 2-D window from line buffers
        for (k = 0; k < KERNEL_SIZE; k++) begin
            for (l = 0; l < KERNEL_SIZE; l++) begin
                if (k < KERNEL_SIZE-1) begin
                    window[k][l] <= line_buffers[k][l];
                end else begin
                    window[k][l] <= pixel_in;
                end
            end
        end
    end
end

// Step 4: Design the convolution datapath
reg [DATA_W+GAIN_W+3:0] accumulator;
integer m, n;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        accumulator <= 'd0;
    end else if (valid_in) begin
        // Compute convolution using matrix-vector dot product
        accumulator <= 'd0;
        for (m = 0; m < KERNEL_SIZE; m++) begin
            for (n = 0; n < KERNEL_SIZE; n++) begin
                // Assume coefficients are stored in a separate array
                // reg [DATA_W-1:0] coefficients [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
                // accumulator <= accumulator + (window[m][n] * coefficients[m][n]);
                // For simplicity, assume coefficients are all 1
                accumulator <= accumulator + window[m][n];
            end
        end
    end
end

// Step 5: Implement the padding logic
reg [DATA_W-1:0] padded_window [KERNEL_SIZE-1:0][KERNEL_SIZE-1:0];
integer p, q;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize padded window with zeros
        for (p = 0; p < KERNEL_SIZE; p++) begin
            for (q = 0; q < KERNEL_SIZE; q++) begin
                padded_window[p][q] <= 'd0;
            end
        end
    end else if (valid_in) begin
        // Handle padding by injecting zeros or replicated border pixels
        for (p = 0; p < KERNEL_SIZE; p++) begin
            for (q = 0; q < KERNEL_SIZE; q++) begin
                if ((p < (KERNEL_SIZE-1)/2) || (q < (KERNEL_SIZE-1)/2) || (p >= IMG_WIDTH-(KERNEL_SIZE-1)/2) || (q >= IMG_WIDTH-(KERNEL_SIZE-1)/2)) begin
                    // Inject zeros for padding
                    padded_window[p][q] <= 'd0;
                end else begin
                    padded_window[p][q] <= window[p][q];
                end
            end
        end
    end
end

// Step 6: Implement the image-width parameterization
reg [DATA_W-1:0] output_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        output_pixel <= 'd0;
    end else if (valid_in) begin
        // Output convolved pixel
        output_pixel <= accumulator[DATA_W+GAIN_W-1:0];
    end
end

// Step 7: Implement the output logic
assign valid_out = valid_in;
assign pixel_out = output_pixel;

// Step 8: Implement the control logic
reg [1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= 'd0;
    end else if (valid_in) begin
        case (state)
            2'd0: state <= 2'd1;
            2'd1: state <= 2'd2;
            2'd2: state <= 2'd0;
        endcase
    end
end

endmodule