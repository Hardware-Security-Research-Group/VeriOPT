`timescale 1ns/1ns

// Module Declaration for parallel-to-serial conversion
module parallel2serial (
    input clk,          // Clock signal
    input rst_n,        // Reset signal (active low)
    input [3:0] d,      // 4-bit parallel data input
    output reg valid_out, // Valid signal indicating the availability of serial output
    output reg dout     // Serial output representing the converted data
);

    // Registers Declaration
    reg [1:0] cnt;      // 2-bit counter for clock cycles
    reg [3:0] data;     // Register to store the parallel data during conversion

    // Register Initialization and Reset Block
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: initialize registers
            cnt <= 2'b00;
            data <= 4'b0000;
            valid_out <= 1'b0;
        end else begin
            // Parallel to Serial Conversion Logic
            if (cnt == 2'b11) begin
                // Load the parallel input data when cnt is 3
                data <= d;
                cnt <= 2'b00; // Reset counter
                valid_out <= 1'b1; // Set valid output
            end else begin
                // Shift data and increment counter
                cnt <= cnt + 1'b1;
                data <= {data[2:0], 1'b0}; // Shift left the data
                valid_out <= 1'b0; // Set valid to 0 during shifts
            end
        end
    end

    // Output Assignment
    always @(*) begin
        dout = data[3]; // MSB of data is assigned to dout
    end

endmodule