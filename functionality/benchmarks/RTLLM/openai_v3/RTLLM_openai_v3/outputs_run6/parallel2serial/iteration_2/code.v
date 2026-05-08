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

// Reset Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Fix: Proper reset of the counter and valid output
        cnt <= 2'b00;
        valid_out <= 1'b0;
    end else begin
        // Data Handling and Counter Logic
        if (cnt == 2'b11) begin
            // Fix: Load new data from input and reset counter when 4 bits are processed
            data <= d;
            cnt <= 2'b00;
        end else begin
            // Increment counter and shift data otherwise
            cnt <= cnt + 1;
            data <= {data[2:0], 1'b0}; // Shift data left by 1 bit
        end
        // Fix: Adjust valid_out logic
        valid_out <= (cnt == 2'b00); // Set valid_out only for the first bit
    end
end

// Serial Output Logic
always @(posedge clk) begin
    // Assign the MSB of data to dout as serial output
    dout <= data[3];
end

endmodule