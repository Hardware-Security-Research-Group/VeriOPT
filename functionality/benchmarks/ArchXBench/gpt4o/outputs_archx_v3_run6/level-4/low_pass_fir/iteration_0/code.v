`timescale 1ns/1ps

// Parameterizable Dual-Port RAM for Coefficient Storage
module dual_port_ram #(
    parameter DEPTH = 128,
    parameter WIDTH = 16
) (
    input wire clk,
    input wire we,
    input wire [$clog2(DEPTH)-1:0] addr,
    input wire [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out
);
    reg [WIDTH-1:0] ram [0:DEPTH-1];

    always @(posedge clk) begin
        if (we) begin
            ram[addr] <= data_in;
        end
        data_out <= ram[addr];
    end
endmodule

// FIR Filter Module
module lowpass_fir #(
    parameter DATA_W  = 16, // Bit width of input sample
    parameter TAP_CNT = 31, // Number of FIR taps (must be odd)
    parameter GAIN_W  = 4   // Bit growth to avoid overflow
)(
    input wire                        clk,       // Clock signal
    input wire                        rst,       // Synchronous reset (active-high)
    input wire                        valid_in,  // Input-sample valid
    input wire [DATA_W-1:0]           data_in,   // Serial input sample stream
    output reg                        valid_out, // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0]    data_out   // Filtered sample (extended width)
);

    // Internal Parameters
    localparam ACC_WIDTH = DATA_W + GAIN_W; // Accumulator width

    // Internal Registers and Wires
    reg [DATA_W-1:0] shift_reg [0:TAP_CNT-1]; // Shift register for input samples
    reg [ACC_WIDTH-1:0] accumulator;          // Accumulator for MAC operation
    reg [$clog2(TAP_CNT):0] tap_counter;      // Counter for taps
    wire [DATA_W-1:0] coeff;                  // Coefficient value
    wire [ACC_WIDTH-1:0] mac_result;          // Result of MAC operation

    // Instantiate Dual-Port RAM for Coefficient Storage
    dual_port_ram #(
        .DEPTH(TAP_CNT),
        .WIDTH(DATA_W)
    ) coeff_ram (
        .clk(clk),
        .we(1'b0), // Coefficients are hardcoded; no write operation
        .addr(tap_counter),
        .data_in(0),
        .data_out(coeff)
    );

    // Shift Register for Input Samples
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            integer j;
            for (j = TAP_CNT-1; j > 0; j = j - 1) begin
                shift_reg[j] <= shift_reg[j-1];
            end
            shift_reg[0] <= data_in;
        end
    end

    // Multiply-Accumulate (MAC) Operation
    assign mac_result = shift_reg[tap_counter] * coeff;

    // Accumulator Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
            tap_counter <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            if (tap_counter < TAP_CNT) begin
                accumulator <= accumulator + mac_result;
                tap_counter <= tap_counter + 1;
            end else begin
                data_out <= accumulator;
                valid_out <= 1;
                tap_counter <= 0;
                accumulator <= 0;
            end
        end
    end

endmodule