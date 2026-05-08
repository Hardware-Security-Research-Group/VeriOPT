`timescale 1ns/1ps

// Module Definition: serial2parallel
module serial2parallel (
    input clk,             // Clock signal
    input rst_n,           // Reset signal (active low)
    input din_serial,      // Serial input data
    input din_valid,       // Validity signal for input data
    output reg [7:0] dout_parallel, // Parallel output data (8 bits wide)
    output reg dout_valid  // Validity signal for the output data
);

    // Internal Registers
    reg [2:0] cnt;         // 3-bit counter to keep track of received bits
    reg [7:0] shift_reg;   // 8-bit shift register for accumulating serial data

    // Always Block for Data Accumulation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset all internal registers and output signals
            cnt <= 3'd0;
            shift_reg <= 8'd0;
            dout_valid <= 1'b0;
            dout_parallel <= 8'd0; // Fix: Ensure parallel output is reset
        end else if (din_valid) begin
            // If din_valid is high, process the serial input data
            // Shift in the new serial data bit into the shift register
            shift_reg <= {shift_reg[6:0], din_serial};
            // Increment the counter
            cnt <= cnt + 1'b1;

            // Output Logic
            if (cnt == 3'd7) begin
                // Fix: Once 8 bits are accumulated, output the parallel data
                dout_parallel <= {shift_reg[6:0], din_serial}; // Include the last bit
                // Set dout_valid to indicate valid parallel output
                dout_valid <= 1'b1;
                // Reset the counter for the next sequence
                cnt <= 3'd0;
            end else begin
                // If not yet 8 bits, ensure dout_valid remains low
                dout_valid <= 1'b0; // Fix: Ensure valid signal resets after being set
            end
        end else begin
            // If din_valid is not high, ensure dout_valid remains low
            dout_valid <= 1'b0; // Fix: Ensure valid signal is reset if not accumulating
        end
    end
endmodule