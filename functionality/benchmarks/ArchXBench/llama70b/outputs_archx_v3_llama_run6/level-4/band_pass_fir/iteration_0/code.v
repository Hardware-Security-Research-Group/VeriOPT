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
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 2: Implement the FIR filter coefficients
reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 3: Design the filter pipeline
reg [DATA_W-1:0] pipeline [0:TAP_CNT-1];
reg [DATA_W+GAIN_W-1:0] acc;
wire [DATA_W+GAIN_W-1:0] sum;

// Step 4: Implement the MAC operations
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 5: Handle edge cases
        acc <= 'd0;
        for (int i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Step 6: Implement the output stage
        if (pipeline[0] != 'd0) begin
            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end

        // Step 7: Implement the datapath
        for (int i = TAP_CNT-1; i > 0; i--) begin
            pipeline[i] <= pipeline[i-1];
        end
        pipeline[0] <= data_in;

        // Step 8: Add control logic
        acc <= 'd0;
        for (int i = 0; i < TAP_CNT; i++) begin
            acc <= acc + (pipeline[i] * COEFFS[i]);
        end
        data_out <= acc;
    end
end

// Step 9: Optimize the design
always @(posedge clk) begin
    // No optimization needed for this design
end

endmodule

// Helper module for MAC operation
module mac #(
    parameter DATA_W  = 16,
    parameter GAIN_W  = 4
) (
    input      [DATA_W-1:0]     data_in,
    input      [DATA_W+GAIN_W-1:0] coeff,
    output     [DATA_W+GAIN_W-1:0] data_out
);
    assign data_out = data_in * coeff;
endmodule