`timescale 1ns/1ps

module parallel2serial (
    input clk,             // Clock signal
    input rst_n,           // Active low reset signal
    input [3:0] d,         // 4-bit parallel data input
    output reg valid_out,  // Valid signal for serial output
    output reg dout        // Serial data output
);

    // Step 2: Declare internal registers
    reg [3:0] data;  // Register to hold the parallel data
    reg [1:0] cnt;   // 2-bit counter to track bit position

    // Step 3 & 4: Always block for reset and serial conversion logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition
            cnt <= 2'b00;            // Reset counter to 0
            valid_out <= 1'b0;       // Reset valid signal to 0
        end else begin
            if (cnt == 2'b11) begin
                // Load parallel data and reset counter at the end of 4 cycles
                data <= d;           // Load the input data into the register
                cnt <= 2'b00;        // Reset counter to 0
                valid_out <= 1'b1;   // Set valid signal to 1
            end else begin
                // Increment counter and shift data for serialization
                cnt <= cnt + 1'b1;   // Increment the counter
                data <= {data[2:0], 1'b0}; // Shift data to the left, LSB becomes 0
                valid_out <= 1'b0;   // Valid signal is 0 during shifting
            end
        end
    end

    // Step 5: Assign the most significant bit of 'data' to 'dout'
    assign dout = data[3];  // The MSB of 'data' is the current serial output

endmodule