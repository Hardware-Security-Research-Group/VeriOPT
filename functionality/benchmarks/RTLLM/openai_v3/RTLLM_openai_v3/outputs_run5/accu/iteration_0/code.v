`timescale 1ns/1ns

// Module Declaration
module accu (
    input clk,                    // Clock input for synchronization
    input rst_n,                  // Active-low reset signal
    input [7:0] data_in,          // 8-bit input data for addition
    input valid_in,               // Input signal indicating readiness for new data
    output reg valid_out,         // Output signal indicating when 4 input data accumulation is reached
    output reg [9:0] data_out     // 10-bit output data representing the accumulated sum
);

// Register Declaration
reg [9:0] accumulator;           // 10-bit register to hold the accumulated sum
reg [1:0] count;                 // 2-bit register to count the number of valid inputs received

// Register Initialization and Reset Logic
always @(negedge rst_n or posedge clk) begin
    if (!rst_n) begin
        // Step 2: Initialize registers at reset
        accumulator <= 10'd0;
        count <= 2'd0;
        valid_out <= 1'b0;
    end else begin
        // Data Accumulation Logic
        if (valid_in) begin
            // Step 3: Increment the count and accumulate the data
            count <= count + 1'b1;
            accumulator <= accumulator + data_in;
            
            // Check if 4 valid inputs have been accumulated
            if (count == 2'd3) begin
                // Step 4: Assign accumulated sum to data_out and set valid_out
                data_out <= accumulator + data_in;
                valid_out <= 1'b1;
                
                // Reset the accumulator and count for the next cycle
                accumulator <= 10'd0;
                count <= 2'd0;
            end else begin
                // Continue accumulating and set valid_out to 0
                valid_out <= 1'b0;
            end
        end else begin
            // If valid_in is not high, maintain valid_out as 0
            valid_out <= 1'b0;
        end
    end
end

endmodule