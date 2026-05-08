module bandpass_fir #(
    parameter DATA_W  = 16,             // Bit width of input sample
    parameter TAP_CNT = 31,             // Odd number of FIR taps (31–255)
    parameter GAIN_W  = 4               // Bit growth to avoid overflow
) (
    input                       clk,    // Clock signal
    input                       rst,    // Synchronous reset (active-high)
    input                       valid_in, // Input-sample valid
    input      [DATA_W-1:0]     data_in, // Serial input sample stream
    output reg                  valid_out, // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Step 2: Coefficient initialization
    reg [DATA_W-1:0] coeffs [0:TAP_CNT-1]; // Coefficient array
    initial begin
        // Predefined coefficients; these could be loaded at runtime as well
        // Example coefficients; replace with actual coefficients as needed
        // Fix: Initialize all TAP_CNT coefficients
        integer j;
        for (j = 0; j < TAP_CNT; j = j + 1) begin
            coeffs[j] = 16'h0001; // Initialize coefficients; update as needed
        end
    end

    // Step 3: Sample buffer management
    reg [DATA_W-1:0] sample_buffer [0:TAP_CNT-1]; // Buffer for input samples
    integer i;
    
    always @(posedge clk) begin
        if (rst) begin
            // Step 8: Reset logic
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                sample_buffer[i] <= 0;
            end
            valid_out <= 0;
            data_out <= 0;
        end else if (valid_in) begin
            // Shift buffer and insert new sample
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                sample_buffer[i] <= sample_buffer[i-1];
            end
            sample_buffer[0] <= data_in;
        end
    end

    // Step 4: Multiply-Accumulate (MAC) Logic
    reg [DATA_W+GAIN_W-1:0] mac; // Accumulation register for MAC operations

    always @(posedge clk) begin
        if (rst) begin
            mac <= 0;
        end else if (valid_in) begin
            mac <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                // Fix: Ensure correct multiplication and accumulation
                mac <= mac + sample_buffer[i] * coeffs[i];
            end
        end
    end

    // Step 6: Valid output handling
    reg [5:0] sample_count; // Counter to track number of samples processed

    always @(posedge clk) begin
        if (rst) begin
            sample_count <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            if (sample_count < TAP_CNT-1) begin
                sample_count <= sample_count + 1;
                valid_out <= 0;
            end else begin
                valid_out <= 1;
                data_out <= mac; // Step 5: Output generation
            end
        end
    end

endmodule