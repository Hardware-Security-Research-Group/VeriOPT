module harris_corner #(
    parameter IMG_WIDTH = 128,
    parameter IMG_HEIGHT = 128,
    parameter PIXEL_W = 8,
    parameter GRAD_W = 16,
    parameter RESP_W = 32,
    parameter K_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [RESP_W-1:0] threshold,
    input [K_W-1:0] k_param,
    output reg is_corner,
    output reg valid_out
);

    // Stage 1: Gradient Calculation
    // Registers for a 3x3 pixel window
    reg [PIXEL_W-1:0] pixel_window[0:2][0:2];

    // Sobel Gradient Outputs
    reg signed [GRAD_W-1:0] I_x, I_y;

    // Stage 2: Gradient Products and Gaussian Smoothing
    reg signed [GRAD_W-1:0] I_x2, I_y2, I_xy;

    // Stage 3: Harris Response Calculation
    reg signed [RESP_W-1:0] det, trace, R;

    // Line Buffer for storing pixel rows
    reg [PIXEL_W-1:0] line_buffer[0:IMG_WIDTH-1][0:1];

    // Pipeline Valid Signals
    reg valid_stages[0:3];

    // Synchronization and Reset Logic
    integer i, j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            is_corner <= 0;
            valid_out <= 0;
            I_x <= 0;
            I_y <= 0;
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;
            det <= 0;
            trace <= 0;
            R <= 0;
            for (i = 0; i < 2; i = i + 1) begin
                for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                    line_buffer[j][i] <= 0;
                end
            end
            for (i = 0; i < 3; i = i + 1) begin
                valid_stages[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift line buffer and pixel window
            for (i = 0; i < 2; i = i + 1) begin
                for (j = 0; j < IMG_WIDTH-1; j = j + 1) begin
                    line_buffer[j][i] <= line_buffer[j+1][i];
                end
                line_buffer[IMG_WIDTH-1][i] <= pixel_window[0][i];
            end

            // Shift pixel window
            for (i = 0; i < 2; i = i + 1) begin
                for (j = 0; j < 2; j = j + 1) begin
                    pixel_window[i][j] <= pixel_window[i][j+1];
                end
            end
            pixel_window[0][2] <= line_buffer[0][0];
            pixel_window[1][2] <= line_buffer[0][1];
            pixel_window[2][2] <= pixel_in;

            // Compute Gradients I_x and I_y with Sobel operators
            I_x <= (pixel_window[0][0] - pixel_window[2][0] +
                    2 * (pixel_window[0][1] - pixel_window[2][1]) +
                    pixel_window[0][2] - pixel_window[2][2]);
            I_y <= (pixel_window[0][0] + 2 * pixel_window[1][0] + pixel_window[2][0] -
                    (pixel_window[0][2] + 2 * pixel_window[1][2] + pixel_window[2][2]));

            // Update valid signal for the next stage
            valid_stages[0] <= valid_in;
        end else begin
            // Maintain valid signal
            valid_stages[0] <= 0;
        end

        // Stage 2: Compute products and apply Gaussian smoothing
        if (valid_stages[0]) begin
            I_x2 <= I_x * I_x; // I_x²
            I_y2 <= I_y * I_y; // I_y²
            I_xy <= I_x * I_y; // I_x·I_y
            // Note: Gaussian smoothing kernel is not explicitly implemented here.
            valid_stages[1] <= 1;
        end else begin
            valid_stages[1] <= 0;
        end

        // Stage 3: Compute Harris Response
        if (valid_stages[1]) begin
            det <= (I_x2 * I_y2) - (I_xy * I_xy);
            trace <= (I_x2 + I_y2);
            R <= det - (k_param * trace * trace);
            valid_stages[2] <= 1;
        end else begin
            valid_stages[2] <= 0;
        end

        // Stage 4: Corner Decision
        if (valid_stages[2]) begin
            if (R > threshold) begin
                is_corner <= 1;
            end else begin
                is_corner <= 0;
            end
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule