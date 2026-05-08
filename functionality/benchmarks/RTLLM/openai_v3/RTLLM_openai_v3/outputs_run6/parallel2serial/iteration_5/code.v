`timescale 1ns/1ns

module parallel2serial (
    input clk,               // Clock signal
    input rst_n,             // Active low reset signal
    input [3:0] d,           // 4-bit parallel data input
    output reg valid_out,    // Valid signal for serial output
    output reg dout          // Serial output
);

// Internal Register Declarations
reg [3:0] data;             // Register to hold input data for serial conversion
reg [1:0] cnt;              // 2-bit counter register

// Reset and Data Handling Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Fix: Reset the counter, valid output, and data
        cnt <= 2'b00;
        valid_out <= 1'b0;
        data <= 4'b0;
    end else begin
        if (cnt == 2'b00) begin
            // Fix: Load new data from input when counter is 0
            data <= d;
            valid_out <= 1'b1; // Set valid_out for the first bit
        end else begin
            // Fix: Shift data and clear valid_out for subsequent bits
            data <= {data[2:0], 1'b0}; // Shift data left by 1 bit
            valid_out <= 1'b0; // Clear valid_out for subsequent bits
        end
        // Fix: Increment counter
        cnt <= cnt + 1;
    end
end

// Serial Output Logic
always @(posedge clk) begin
    // Fix: Assign the MSB of data to dout as serial output
    dout <= data[3];
end

endmodule