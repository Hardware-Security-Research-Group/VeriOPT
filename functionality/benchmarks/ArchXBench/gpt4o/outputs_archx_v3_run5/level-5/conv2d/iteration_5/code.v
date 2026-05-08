// Define the dual-port RAM module for line buffer storage
module dual_port_RAM #(parameter DEPTH = 64, parameter WIDTH = 8) (
    input wire clk,
    input wire we,
    input wire [$clog2(DEPTH)-1:0] addr,
    input wire [WIDTH-1:0] din,
    output reg [WIDTH-1:0] dout
);
    reg [WIDTH-1:0] RAM[0:DEPTH-1];

    // Ensure correct read and write operations
    always @(posedge clk) begin
        if (we) begin
            RAM[addr] <= din; // Write operation
        end
        dout <= RAM[addr];    // Read operation
    end
endmodule

module conv2d #(
    parameter DATA_W      = 8,
    parameter IMG_WIDTH   = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W      = 4,
    parameter int COEFFS[KERNEL_SIZE*KERNEL_SIZE] = '{1,1,1,1,1,1,1,1,1} // Ensure COEFFS is properly initialized
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     pixel_in,
    output reg                  valid_out,
    output reg [DATA_W+GAIN_W-1:0] pixel_out
);

    // Step 2: Initialize Line Buffers
    // Instantiate line buffers for (KERNEL_SIZE-1) lines
    reg [DATA_W-1:0] line_buffer[KERNEL_SIZE-1:0][IMG_WIDTH-1:0];
    integer i, j;

    // Step 7: Manage Control Logic
    reg [$clog2(IMG_WIDTH)-1:0] pixel_count;
    reg [$clog2(IMG_WIDTH)-1:0] line_count;

    // Step 3: Construct the 2D Window
    reg [DATA_W-1:0] window[KERNEL_SIZE*KERNEL_SIZE-1:0];
    
    // Step 4: Perform Convolution
    reg signed [DATA_W+GAIN_W+3:0] accumulator; // Ensure accumulator is signed for proper arithmetic

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            pixel_count <= 0;
            line_count <= 0;
            pixel_out <= 0;
        end else begin
            // Shift pixels into line buffers and window
            if (valid_in) begin
                // Fix: Ensure line buffers shift correctly
                for (i = KERNEL_SIZE-2; i > 0; i = i - 1) begin
                    for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                        line_buffer[i][j] <= line_buffer[i-1][j];
                    end
                end
                for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                    line_buffer[0][j] <= (pixel_count == j) ? pixel_in : line_buffer[0][j];
                end

                // Construct the 2D window
                for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                    for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                        window[i*KERNEL_SIZE+j] <= (pixel_count >= j && line_count >= i) ? line_buffer[i][pixel_count-j] : 0;
                    end
                end

                // Perform convolution
                accumulator = 0;
                for (i = 0; i < KERNEL_SIZE*KERNEL_SIZE; i = i + 1) begin
                    accumulator = accumulator + (window[i] * COEFFS[i]);
                end

                // Step 5: Handle Edge Padding
                // Basic zero-padding is handled by defaulting window to zero

                // Produce output
                valid_out <= (line_count >= KERNEL_SIZE-1) && (pixel_count >= KERNEL_SIZE-1);
                pixel_out <= accumulator[DATA_W+GAIN_W+3:DATA_W+GAIN_W]; // Adjust bit width

                // Step 7: Manage Control Logic
                if (pixel_count < IMG_WIDTH - 1) begin
                    pixel_count <= pixel_count + 1;
                end else begin
                    pixel_count <= 0;
                    if (line_count < IMG_WIDTH - 1)
                        line_count <= line_count + 1;
                end
            end
        end
    end
endmodule