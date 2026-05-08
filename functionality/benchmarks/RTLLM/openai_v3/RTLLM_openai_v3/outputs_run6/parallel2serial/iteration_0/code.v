`timescale 1ns/1ns

// Step 1: Module Declaration
module parallel2serial (
    input clk,               // Clock signal
    input rst_n,             // Active low reset signal
    input [3:0] d,           // 4-bit parallel data input
    output reg valid_out,    // Valid signal for serial output
    output reg dout          // Serial output
);

// Step 2: Internal Register Declarations
reg [3:0] data;             // Register to hold input data for serial conversion
reg [1:0] cnt;              // 2-bit counter register

// Step 3: Reset Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the counter and valid output when rst_n is low
        cnt <= 2'b00;
        valid_out <= 1'b0;
    end else begin
        // Step 4: Data Handling and Counter Logic
        if (cnt == 2'b11) begin
            // Load new data from input and reset counter when 4 bits are processed
            data <= d;
            cnt <= 2'b00;
            valid_out <= 1'b1; // Set valid_out to indicate valid data
        end else begin
            // Increment counter, shift data, and clear valid_out otherwise
            cnt <= cnt + 1;
            valid_out <= 1'b0;
            data <= {data[2:0], 1'b0}; // Shift data left by 1 bit
        end
    end
end

// Step 5: Serial Output Logic
always @(posedge clk) begin
    // Assign the MSB of data to dout as serial output
    dout <= data[3];
end

endmodule