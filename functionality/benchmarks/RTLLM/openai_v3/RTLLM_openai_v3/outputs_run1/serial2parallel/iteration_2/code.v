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
            // Fix: Reset condition to initialize all registers
            shift_reg <= 8'b0; // Initialize shift register
            cnt <= 4'b0;       // Initialize counter
            dout_parallel <= 8'b0; // Initialize parallel output
            dout_valid <= 1'b0;    // Initialize valid signal
        end else if (din_valid) begin
            // If input data is valid, shift the register and insert the new serial data
            shift_reg <= {shift_reg[WIDTH-2:0], din_serial};
            cnt <= cnt + 1;

            // Fix: Check if 8 bits have been received
            if (cnt == (WIDTH - 1)) begin
                dout_parallel <= {shift_reg[WIDTH-2:0], din_serial}; // Assign the parallel data
                dout_valid <= 1'b1; // Set dout_valid high
                cnt <= 4'b0; // Reset counter after processing 8 bits
            end else begin
                dout_valid <= 1'b0; // Reset dout_valid if cnt is not 8
            end
        end else begin
            dout_valid <= 1'b0; // Ensure dout_valid is reset when din_valid is not asserted
        end
    end

endmodule