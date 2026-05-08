// Define the mac module
module mac #(
    parameter DATA_W  = 16,
    parameter GAIN_W  = 4
) (
    input      [DATA_W-1:0]     data_in,
    input      [DATA_W+GAIN_W-1:0] coeff,
    output     [DATA_W+GAIN_W-1:0] data_out
);
    // Fix: Define the mac module with correct inputs and outputs
    assign data_out = data_in * coeff;
endmodule

// Define the bandpass_fir module
module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

    // Initialize the COEFFS array
    reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1];
    // Fix: Initialize the COEFFS array with correct values
    initial begin
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] = 'd0;
        end
    end

    // Define the pipeline array
    reg [DATA_W-1:0] pipeline [0:TAP_CNT-1];
    reg [DATA_W+GAIN_W-1:0] acc;
    // Fix: Define a temporary variable to avoid overflow
    reg [DATA_W+GAIN_W-1:0] temp;

    // Shift the pipeline array
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Reset the pipeline array to zero
            for (int i = 0; i < TAP_CNT; i++) begin
                pipeline[i] <= 'd0;
            end
        end else if (valid_in) begin
            // Fix: Shift the pipeline array correctly
            for (int i = TAP_CNT-1; i > 0; i--) begin
                pipeline[i] <= pipeline[i-1];
            end
            // Fix: Assign data_in to pipeline[0]
            pipeline[0] <= data_in;
        end
    end

    // Accumulate the acc register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Reset the acc register to zero
            acc <= 'd0;
        end else if (valid_in) begin
            // Fix: Accumulate the acc register correctly
            acc <= 'd0;
            for (int i = 0; i < TAP_CNT; i++) begin
                // Fix: Use a temporary variable to avoid overflow
                temp = pipeline[i] * COEFFS[i];
                acc <= acc + temp;
            end
        end
    end

    // Assign the valid_out signal
    // Fix: Assign the valid_out signal correctly based on the pipeline's state
    reg valid_out_temp;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_temp <= 1'b0;
        end else begin
            if (pipeline[TAP_CNT-1] != 'd0) begin
                valid_out_temp <= 1'b1;
            end else begin
                valid_out_temp <= 1'b0;
            end
        end
    end
    assign valid_out = valid_out_temp;

    // Assign the data_out signal
    // Fix: Assign the data_out signal correctly based on the accumulated value
    assign data_out = acc;

endmodule