module conv1d #(
    parameter DATA_W = 8,            // Bit width of input sample
    parameter KERNEL_SIZE = 5,       // Odd kernel length (3–7)
    parameter GAIN_W = 4             // Bit growth to avoid overflow
) (
    input                       clk,          // Clock signal
    input                       rst,          // Synchronous reset (active-high)
    input                       valid_in,     // Input-sample valid
    input      [DATA_W-1:0]     data_in,      // Serial input sample stream
    output reg                  valid_out,    // Output-sample valid
    output reg [DATA_W+GAIN_W-1:0] data_out   // Convolved sample (extended width)
);

    // Internal Registers and Wires
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE-1]; // Step 2: Shift Register Array
    reg [DATA_W+GAIN_W+3:0] accumulator;          // Step 3: Accumulator for MAC operations
    reg [DATA_W-1:0] coeffs [0:KERNEL_SIZE-1];    // Step 4: Coefficients Storage
    integer i;                                    // Loop index

    // Step 5: Output Generation Control
    reg [2:0] valid_counter;                      // Counter to manage initial latency

    // Step 1: Initialize Coefficients (Hardcoded for simplicity; replaceable by runtime load logic)
    initial begin
        coeffs[0] = 8'd1;
        coeffs[1] = 8'd2;
        coeffs[2] = 8'd1;
        coeffs[3] = 8'd0;
        coeffs[4] = 8'd0;
    end

    // Step 2: Shift Register Implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < KERNEL_SIZE; i = i + 1)
                shift_reg[i] <= 0;
        end else if (valid_in) begin
            shift_reg[0] <= data_in;
            for (i = 1; i < KERNEL_SIZE; i = i + 1)
                shift_reg[i] <= shift_reg[i-1];
        end
    end

    // Step 3: Multiply-Accumulate Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
            valid_counter <= 0;
            valid_out <= 0;
        end else begin
            if (valid_in) begin
                accumulator <= 0;
                for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                    accumulator <= accumulator + shift_reg[i] * coeffs[i];
                end
            end

            // Step 5: Generate valid_out and data_out
            if (valid_counter < KERNEL_SIZE-1) begin
                valid_counter <= valid_counter + 1;
                valid_out <= 0;
            end else begin
                valid_out <= 1;
                data_out <= accumulator[DATA_W+GAIN_W+3:4]; // Consider sign-extension and truncation
            end
        end
    end
endmodule