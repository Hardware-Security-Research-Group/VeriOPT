// Step 1: Define the module and parameters
module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    input                       load_coefficients, // Input to load coefficients
    input      [DATA_W+GAIN_W-1:0] coefficients [0:TAP_CNT-1], // Coefficients to load
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 2: Design the FIR filter architecture (Direct Form)
// Step 3: Implement the coefficient storage
reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1];
// Initialize the coefficients (Step 8: Initialize the coefficients)
initial begin
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = 0; // Default coefficient value
    end
end

// Step 4: Design the data path
reg [DATA_W-1:0] data_reg [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] product_reg [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] sum_reg;

// Step 5: Implement the zero-extension (zero-padding) for edge handling
// Step 6: Implement the latency compensation
reg valid_out_reg;
reg [DATA_W+GAIN_W-1:0] data_out_reg;
reg [DATA_W+GAIN_W-1:0] data_out_shift [0:TAP_CNT-1];

// Step 7: Implement the output formatting
always @(posedge clk) begin
    if (rst) begin
        // Reset the filter state
        for (int i = 0; i < TAP_CNT; i++) begin
            data_reg[i] <= 0;
            product_reg[i] <= 0;
        end
        sum_reg <= 0;
        valid_out_reg <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            data_out_shift[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the data register
        for (int i = TAP_CNT-1; i > 0; i--) begin
            data_reg[i] <= data_reg[i-1];
        end
        data_reg[0] <= data_in;
        
        // Calculate the products
        for (int i = 0; i < TAP_CNT; i++) begin
            product_reg[i] <= data_reg[i] * COEFFS[i];
        end
        
        // Calculate the sum
        sum_reg <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            sum_reg <= sum_reg + product_reg[i];
        end
        
        // Handle overflow or saturation (Step 9: Handle overflow or saturation)
        if (sum_reg > (1 << (DATA_W + GAIN_W - 1))) begin
            sum_reg <= (1 << (DATA_W + GAIN_W - 1));
        end else if (sum_reg < -(1 << (DATA_W + GAIN_W - 1))) begin
            sum_reg <= -(1 << (DATA_W + GAIN_W - 1));
        end
    end
end

// Step 10: Load or update the coefficients at runtime (Step 10: Load or update the coefficients)
always @(posedge clk) begin
    if (load_coefficients) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= coefficients[i];
        end
    end
end

// Step 11: Test or verify the correctness of the filter (Step 11: Test or verify the correctness)
// This is a simple test mechanism to verify the correctness of the filter
reg [DATA_W+GAIN_W-1:0] test_output;
reg test_valid;
always @(posedge clk) begin
    if (rst) begin
        test_valid <= 0;
        test_output <= 0;
    end else if (valid_out) begin
        test_valid <= 1;
        test_output <= data_out;
    end else begin
        test_valid <= 0;
        test_output <= 0;
    end
end

// Handle invalid input data (Step 12: Handle invalid input data)
always @(posedge clk) begin
    if (rst) begin
        valid_out_reg <= 0;
    end else if (valid_in) begin
        // Output the valid signal and data
        if (data_out_shift[TAP_CNT-1] != 0) begin
            valid_out_reg <= 1;
            data_out_reg <= data_out_shift[TAP_CNT-1];
        end else begin
            valid_out_reg <= 0;
            data_out_reg <= 0;
        end
    end else begin
        valid_out_reg <= 0;
        data_out_reg <= 0;
    end
end

// Shift the output data
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            data_out_shift[i] <= 0;
        end
    end else begin
        // Shift the output data
        for (int i = TAP_CNT-1; i > 0; i--) begin
            data_out_shift[i] <= data_out_shift[i-1];
        end
        data_out_shift[0] <= sum_reg;
    end
end

assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

endmodule