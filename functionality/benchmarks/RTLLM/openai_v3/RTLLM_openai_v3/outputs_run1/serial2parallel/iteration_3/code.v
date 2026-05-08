`timescale 1ns/1ns

module serial2parallel(
    input wire clk,
    input wire rst_n,
    input wire din_serial,
    input wire din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

    parameter WIDTH = 8; // Define the width of parallel data

    reg [WIDTH-1:0] shift_reg; // Register to store serial data until it forms a complete parallel word
    reg [3:0] cnt; // 4-bit counter to keep track of the number of bits received

    // Sequential Logic for Data Reception and Processing
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Fix: Ensure all registers are reset
            shift_reg <= 8'b0; // Initialize shift register
            cnt <= 4'b0;       // Initialize counter
            dout_parallel <= 8'b0; // Initialize parallel output
            dout_valid <= 1'b0;    // Initialize valid signal
        end else if (din_valid) begin
            // Fix: Only process data if din_valid is high
            shift_reg <= {shift_reg[WIDTH-2:0], din_serial}; // Shift in the new serial bit
            cnt <= cnt + 1; // Increment the counter

            // Fix: Check if a complete byte has been received
            if (cnt == (WIDTH - 1)) begin
                dout_parallel <= {shift_reg[WIDTH-2:0], din_serial}; // Output the parallel data
                dout_valid <= 1'b1; // Set the valid signal
                cnt <= 4'b0; // Reset the counter for the next byte
            end else begin
                dout_valid <= 1'b0; // Reset the valid signal if not complete
            end
        end else begin
            dout_valid <= 1'b0; // Ensure dout_valid is reset when din_valid is not asserted
        end
    end

endmodule