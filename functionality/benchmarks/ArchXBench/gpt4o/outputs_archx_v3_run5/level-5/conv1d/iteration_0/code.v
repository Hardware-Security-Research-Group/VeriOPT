`timescale 1ns/1ns

// Define the conv1d module
module conv1d #(
    parameter DATA_W      = 8,            // Bit width of input sample
    parameter KERNEL_SIZE = 5,            // Length of the convolution kernel
    parameter GAIN_W      = 4             // Bit growth to avoid overflow
) (
    input                       clk,      // Clock signal
    input                       rst,      // Synchronous reset (active-high)
    input                       valid_in, // Input-sample valid
    input      [DATA_W-1:0]     data_in,  // Serial input sample stream
    input                       coeff_load, // Coefficient loading enable
    input      [DATA_W-1:0]     coeff_in,  // Coefficient input for runtime loading
    input      [$clog2(KERNEL_SIZE)-1:0] coeff_index, // Index for loading coefficients
    output reg                  valid_out,// Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Convolved sample (extended width)
);

    // Define a shift register for sliding window
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1];
    
    // Define coefficients for the convolution kernel
    reg signed [DATA_W-1:0] coefficients [0:KERNEL_SIZE-1];
    
    // Define an accumulator for multiply-accumulate operations
    reg signed [DATA_W+GAIN_W+KERNEL_SIZE-1:0] accumulator;
    
    // Define an internal variable to track the initial latency
    integer i;
    
    // Initialize the coefficients (example fixed coefficients)
    initial begin
        coefficients[0] = 8'h01; // Example coefficient value
        coefficients[1] = 8'h02; // Example coefficient value
        coefficients[2] = 8'h03; // Example coefficient value
        coefficients[3] = 8'h02; // Example coefficient value
        coefficients[4] = 8'h01; // Example coefficient value
    end
    
    // Runtime coefficient loading logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset coefficients to default values
            coefficients[0] <= 8'h01; // Reset coefficient value
            coefficients[1] <= 8'h02; // Reset coefficient value
            coefficients[2] <= 8'h03; // Reset coefficient value
            coefficients[3] <= 8'h02; // Reset coefficient value
            coefficients[4] <= 8'h01; // Reset coefficient value
        end else if (coeff_load) begin
            // Load coefficient dynamically based on index
            coefficients[coeff_index] <= coeff_in;
        end
    end
    
    // Shift register logic to handle the sliding window
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the shift register and accumulator
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= 0;
            end
            accumulator <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            // Shift data into the shift register
            for (i = KERNEL_SIZE-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
            
            // Perform multiply-accumulate operation
            accumulator = 0;
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                accumulator = accumulator + shift_reg[i] * coefficients[i];
            end
            
            // Assign the result to data_out and set valid_out
            data_out <= accumulator[DATA_W+GAIN_W-1:0]; // Truncate to appropriate width
            valid_out <= 1;
        end else begin
            valid_out <= 0; // Maintain valid_out low when valid_in is low
        end
    end

endmodule