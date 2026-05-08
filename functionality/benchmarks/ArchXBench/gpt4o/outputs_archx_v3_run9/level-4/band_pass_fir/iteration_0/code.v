module bandpass_fir #(
    parameter DATA_W  = 16,  // Bit width of input sample
    parameter TAP_CNT = 31,  // Odd number of FIR taps (31–255)
    parameter GAIN_W  = 4    // Bit growth to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

    // Internal Registers and Wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for input samples
    reg valid_pipeline [0:TAP_CNT-1];         // Pipeline to propagate valid signal
    wire [DATA_W+GAIN_W-1:0] mac_accumulator; // Accumulator for MAC operation
    reg [DATA_W+GAIN_W-1:0] output_reg;       // Register to hold the final output
    reg [DATA_W+GAIN_W-1:0] mac_result;       // Intermediate result for MAC

    // Coefficients (ROM-based, for simplicity hardcoded here)
    reg [DATA_W-1:0] COEFFS [0:TAP_CNT-1];
    initial begin
        // Initialize COEFFS with desired band-pass filter coefficients
        // This is a placeholder, coefficients need to be set as per requirement
        COEFFS[0] = 16'h1234; // Example coefficient
        // ...
        COEFFS[TAP_CNT-1] = 16'h5678; // Example coefficient
    end

    // Step 1: Input Data Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset shift register and valid pipeline
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
                valid_pipeline[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift input data into the shift register
            integer j;
            for (j = TAP_CNT-1; j > 0; j = j - 1) begin
                shift_reg[j] <= shift_reg[j-1];
                valid_pipeline[j] <= valid_pipeline[j-1];
            end
            shift_reg[0] <= data_in;
            valid_pipeline[0] <= valid_in;
        end
    end

    // Step 2: MAC Operation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mac_result <= 0;
        end else if (valid_pipeline[TAP_CNT-1]) begin
            mac_result <= 0;
            integer k;
            for (k = 0; k < TAP_CNT; k = k + 1) begin
                mac_result <= mac_result + shift_reg[k] * COEFFS[k];
            end
        end
    end

    // Step 3: Output Computation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            output_reg <= 0;
            data_out <= 0;
        end else if (valid_pipeline[TAP_CNT-1]) begin
            output_reg <= mac_result;
            data_out <= output_reg;
        end
    end

    // Step 4: Output Valid Signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
        end else begin
            valid_out <= valid_pipeline[TAP_CNT-1];
        end
    end

endmodule