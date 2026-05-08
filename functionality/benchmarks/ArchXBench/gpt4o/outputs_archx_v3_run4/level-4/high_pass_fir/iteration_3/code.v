// Verilog code for high-pass FIR filter module with specified functionality

module highpass_fir #(
    parameter DATA_W  = 16,      // Bit width of input sample
    parameter TAP_CNT = 31,      // Odd number of FIR taps (15–127)
    parameter GAIN_W  = 4        // Bit growth to avoid overflow
) (
    input                       clk,          // Clock signal
    input                       rst,          // Synchronous reset (active-high)
    input                       valid_in,     // Input-sample valid
    input      [DATA_W-1:0]     data_in,      // Serial input sample stream
    output reg                  valid_out,    // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out   // Filtered sample (extended width)
);

    // Fix: Define each coefficient explicitly using separate localparams
    localparam integer COEFF0 = -1;
    localparam integer COEFF1 = -1;
    localparam integer COEFF2 = -1;
    localparam integer COEFF3 = -1;
    localparam integer COEFF4 = -1;
    localparam integer COEFF5 = -1;
    localparam integer COEFF6 = -1;
    localparam integer COEFF7 = -1;
    localparam integer COEFF8 = -1;
    localparam integer COEFF9 = -1;
    localparam integer COEFF10 = -1;
    localparam integer COEFF11 = -1;
    localparam integer COEFF12 = -1;
    localparam integer COEFF13 = -1;
    localparam integer COEFF14 = 31;
    localparam integer COEFF15 = -1;
    localparam integer COEFF16 = -1;
    localparam integer COEFF17 = -1;
    localparam integer COEFF18 = -1;
    localparam integer COEFF19 = -1;
    localparam integer COEFF20 = -1;
    localparam integer COEFF21 = -1;
    localparam integer COEFF22 = -1;
    localparam integer COEFF23 = -1;
    localparam integer COEFF24 = -1;
    localparam integer COEFF25 = -1;
    localparam integer COEFF26 = -1;
    localparam integer COEFF27 = -1;
    localparam integer COEFF28 = -1;
    localparam integer COEFF29 = -1;
    localparam integer COEFF30 = -1;

    // Declare registers and wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for samples
    reg [DATA_W+GAIN_W-1:0] accumulator;      // Accumulator for MAC operations
    integer i;                                // Loop variable for shift and MAC

    // Add a counter to manage latency
    reg [$clog2(TAP_CNT)-1:0] latency_counter; // Counter for managing pipeline latency

    // Implementation step 1: Initialize shift register, accumulator, and latency counter
    always @(posedge clk) begin
        if (rst) begin
            // Reset logic
            valid_out <= 0;
            data_out <= 0;
            accumulator <= 0;
            latency_counter <= 0;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Step 2: Shift in new sample
            for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;

            // Step 3: MAC operation
            accumulator <= 0; // Reset accumulator
            // Fix: Use individual coefficients for MAC operation
            accumulator <= accumulator + shift_reg[0] * COEFF0;
            accumulator <= accumulator + shift_reg[1] * COEFF1;
            accumulator <= accumulator + shift_reg[2] * COEFF2;
            accumulator <= accumulator + shift_reg[3] * COEFF3;
            accumulator <= accumulator + shift_reg[4] * COEFF4;
            accumulator <= accumulator + shift_reg[5] * COEFF5;
            accumulator <= accumulator + shift_reg[6] * COEFF6;
            accumulator <= accumulator + shift_reg[7] * COEFF7;
            accumulator <= accumulator + shift_reg[8] * COEFF8;
            accumulator <= accumulator + shift_reg[9] * COEFF9;
            accumulator <= accumulator + shift_reg[10] * COEFF10;
            accumulator <= accumulator + shift_reg[11] * COEFF11;
            accumulator <= accumulator + shift_reg[12] * COEFF12;
            accumulator <= accumulator + shift_reg[13] * COEFF13;
            accumulator <= accumulator + shift_reg[14] * COEFF14;
            accumulator <= accumulator + shift_reg[15] * COEFF15;
            accumulator <= accumulator + shift_reg[16] * COEFF16;
            accumulator <= accumulator + shift_reg[17] * COEFF17;
            accumulator <= accumulator + shift_reg[18] * COEFF18;
            accumulator <= accumulator + shift_reg[19] * COEFF19;
            accumulator <= accumulator + shift_reg[20] * COEFF20;
            accumulator <= accumulator + shift_reg[21] * COEFF21;
            accumulator <= accumulator + shift_reg[22] * COEFF22;
            accumulator <= accumulator + shift_reg[23] * COEFF23;
            accumulator <= accumulator + shift_reg[24] * COEFF24;
            accumulator <= accumulator + shift_reg[25] * COEFF25;
            accumulator <= accumulator + shift_reg[26] * COEFF26;
            accumulator <= accumulator + shift_reg[27] * COEFF27;
            accumulator <= accumulator + shift_reg[28] * COEFF28;
            accumulator <= accumulator + shift_reg[29] * COEFF29;
            accumulator <= accumulator + shift_reg[30] * COEFF30;

            // Step 4: Manage latency
            if (latency_counter < TAP_CNT - 1) begin
                latency_counter <= latency_counter + 1;
                valid_out <= 0;
            end else begin
                // Step 5: Generate output
                data_out <= accumulator;
                valid_out <= 1;  // Set valid output
            end
        end else begin
            valid_out <= 0;  // Maintain valid_out low if no valid input
        end
    end

endmodule