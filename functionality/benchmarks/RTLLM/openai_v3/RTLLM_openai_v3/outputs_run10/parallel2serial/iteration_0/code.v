`timescale 1ns/1ns

module parallel2serial (
    input clk,
    input rst_n,
    input [3:0] d,
    output reg valid_out,
    output reg dout
);

// Step 2: Declare internal registers
// Register to hold the parallel input data
reg [3:0] data;
// 2-bit counter to track the number of bits shifted out
reg [1:0] cnt;
// Register to hold the valid signal
reg valid;

// Step 3: Implement the parallel-to-serial conversion logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset condition logic
    if (!rst_n) begin
        data <= 4'b0;     // Reset data register
        cnt <= 2'b0;      // Reset counter
        valid <= 1'b0;    // Reset valid signal
    end else begin
        // Step 5: Data loading and shifting logic
        if (cnt == 2'b11) begin
            data <= d;           // Load new parallel data
            cnt <= 2'b0;         // Reset counter
            valid <= 1'b1;       // Set valid signal indicating serial output is valid
        end else begin
            cnt <= cnt + 1'b1;   // Increment counter
            data <= {data[2:0], 1'b0}; // Shift left to prepare the next bit for output
            valid <= 1'b0;       // Reset valid signal
        end
    end
end

// Step 6: Assign the most significant bit of data to dout
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        dout <= 1'b0;   // Reset dout on reset
    else
        dout <= data[3]; // Output the MSB of data register
end

// Step 7: Assign valid register to valid_out
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        valid_out <= 1'b0; // Reset valid_out on reset
    else
        valid_out <= valid; // Assign valid register value to valid_out
end

endmodule