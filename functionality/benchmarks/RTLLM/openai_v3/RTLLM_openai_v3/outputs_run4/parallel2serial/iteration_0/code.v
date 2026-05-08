`timescale 1ns/1ns

// Step 1: Module Declaration
module parallel2serial (
    input clk,            // Clock signal
    input rst_n,          // Active low reset signal
    input [3:0] d,        // 4-bit parallel data input
    output reg valid_out, // Valid signal for serial output
    output reg dout       // Serial output representing converted data
);

    // Step 2: Declare Registers
    reg [3:0] data; // Register to hold the 4-bit parallel data
    reg [1:0] cnt;  // 2-bit counter to track bit position
    reg valid;      // Register to indicate valid serial output

    // Step 3: Sequential Logic
    always @(posedge clk or negedge rst_n) begin
        // Step 4: Reset Logic
        if (!rst_n) begin
            cnt <= 2'd0;   // Reset counter to 0
            valid <= 1'b0; // Reset valid signal
            data <= 4'd0;  // Optionally reset data register
        end else begin
            // Step 5: Serial Conversion Logic
            if (cnt == 2'd3) begin
                data <= d;       // Load new parallel input
                cnt <= 2'd0;     // Reset counter
                valid <= 1'b1;   // Set valid signal
            end else begin
                cnt <= cnt + 1'd1; // Increment counter
                valid <= 1'b0;     // Clear valid signal
                data <= data << 1; // Shift data left by one bit
            end
        end
    end

    // Step 6: Output Logic
    assign dout = data[3];  // Assign dout to MSB of data
    assign valid_out = valid; // Assign valid_out to valid signal

endmodule