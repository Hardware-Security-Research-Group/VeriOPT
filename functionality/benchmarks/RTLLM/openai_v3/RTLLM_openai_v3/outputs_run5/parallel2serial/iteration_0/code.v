`timescale 1ns/1ns

module parallel2serial (
    input clk,            // Clock signal
    input rst_n,          // Active low reset signal
    input [3:0] d,        // 4-bit parallel data input
    output reg valid_out, // Valid signal indicating availability of serial output
    output reg dout       // Serial output representing converted data
);

    // Step 2: Register Declarations
    reg [3:0] data;  // Register to hold the input data temporarily
    reg [1:0] cnt;   // 2-bit counter to track bit position

    // Step 4: Always Block for Sequential Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset Logic (Step 4a)
            cnt <= 2'd0;        // Reset counter to 0
            valid_out <= 1'b0;  // Reset valid_out to 0
            data <= 4'd0;       // Reset data to 0
        end else begin
            if (cnt == 2'd3) begin
                // Load new data and reset counter (Step 4b)
                data <= d;          // Load parallel input into data register
                cnt <= 2'd0;        // Reset counter to 0
                valid_out <= 1'b1;  // Set valid_out to 1
            end else begin
                // Increment counter and shift data (Step 4c)
                cnt <= cnt + 1;              // Increment counter
                data <= {data[2:0], 1'b0};   // Shift data left
                valid_out <= 1'b0;           // Set valid_out to 0
            end
        end
    end

    // Step 5: Assign Output Signals
    assign dout = data[3];  // Assign MSB of data to dout

endmodule