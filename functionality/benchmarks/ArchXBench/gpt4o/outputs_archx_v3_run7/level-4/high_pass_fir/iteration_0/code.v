// Define the highpass_fir module with parameters for data width, tap count, and gain width
module highpass_fir #(
    parameter DATA_W  = 16,  // Bit width of input sample
    parameter TAP_CNT = 31,  // Number of FIR taps (must be odd, 15-127)
    parameter GAIN_W  = 4    // Bit growth to avoid overflow
) (
    input                       clk,        // Clock signal
    input                       rst,        // Synchronous reset (active-high)
    input                       valid_in,   // Input-sample valid
    input      [DATA_W-1:0]     data_in,    // Serial input sample stream
    output reg                  valid_out,  // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out // Filtered sample (extended width)
);

// Step 2: Shift Register for Input Samples
reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1];
integer i;

// Step 3: Coefficient Storage
reg [DATA_W-1:0] coeff [0:TAP_CNT-1];
// Initialize the coefficients (example values, replace with actual HPF coefficients)
initial begin
    coeff[0] = 16'h0001; // Example coefficient values
    coeff[1] = 16'hFFFE;
    // ... Initialize all coefficients here
    coeff[TAP_CNT-1] = 16'h0001;
end

// Step 4: Multiply-Accumulate (MAC) Unit
reg [DATA_W+GAIN_W-1:0] mac_result;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        mac_result <= 0;
    end else if (valid_in) begin
        mac_result <= 0;
        for (i = 0; i < TAP_CNT; i = i + 1) begin
            mac_result <= mac_result + shift_reg[i] * coeff[i];
        end
    end
end

// Step 5: Valid Signal Pipelining
reg [TAP_CNT-1:0] valid_pipeline;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_pipeline <= 0;
    end else begin
        valid_pipeline <= {valid_pipeline[TAP_CNT-2:0], valid_in};
    end
end

// Step 6: Output Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out <= 0;
        valid_out <= 0;
    end else begin
        if (valid_pipeline[TAP_CNT-1]) begin
            data_out <= mac_result;
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
end

// Step 7: Shift Register Update
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (i = 0; i < TAP_CNT; i = i + 1) begin
            shift_reg[i] <= 0;
        end
    end else if (valid_in) begin
        shift_reg[0] <= data_in;
        for (i = 1; i < TAP_CNT; i = i + 1) begin
            shift_reg[i] <= shift_reg[i-1];
        end
    end
end

endmodule