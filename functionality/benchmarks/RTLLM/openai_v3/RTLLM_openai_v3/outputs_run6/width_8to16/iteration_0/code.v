`timescale 1ns/1ps

// Module Declaration: width_8to16
module width_8to16 (
    input clk,           // Clock signal
    input rst_n,         // Active-low reset signal
    input valid_in,      // Valid input signal indicating data validity
    input [7:0] data_in, // 8-bit data input to be converted
    output reg valid_out,// Output signal indicating the validity of the output data
    output reg [15:0] data_out // 16-bit data output resulting from the conversion
);

    // Register to temporarily store the first 8-bit data
    reg [7:0] data_lock;
    // Register to track the state of data input (whether the first data has been stored)
    reg flag;

    always @(posedge clk or negedge rst_n) begin
        // Reset Logic: On reset (active-low), clear all registers
        if (!rst_n) begin
            data_out <= 16'b0;  // Clear the output data register
            valid_out <= 1'b0;  // Clear the valid output signal
            data_lock <= 8'b0;  // Clear the temporary data storage
            flag <= 1'b0;       // Clear the flag indicating state of data input
        end else begin
            // Data Locking and Concatenation Logic
            if (valid_in) begin
                if (!flag) begin
                    // First valid data received, store in data_lock and set flag
                    data_lock <= data_in;
                    flag <= 1'b1;
                end else begin
                    // Second valid data received, concatenate with data_lock
                    data_out <= {data_lock, data_in};
                    valid_out <= 1'b1;   // Set valid_out to indicate valid output
                    flag <= 1'b0;        // Reset flag for next data conversion
                end
            end else begin
                // Ensure valid_out is only high for one clock cycle
                valid_out <= 1'b0;
            end
        end
    end

endmodule