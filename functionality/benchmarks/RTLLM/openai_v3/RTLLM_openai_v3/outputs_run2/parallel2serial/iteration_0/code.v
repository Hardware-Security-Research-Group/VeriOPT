module parallel2serial (
    input clk,          // Clock signal for synchronous operations
    input rst_n,        // Active low reset signal
    input [3:0] d,      // 4-bit parallel data input
    output reg valid_out, // Indicates valid serial output
    output reg dout     // Serial output
);

// Register to hold the parallel input data during processing
reg [3:0] data;

// 2-bit counter to keep track of bit position being serialized
reg [1:0] cnt;

// Always block for reset and data handling logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 2: Reset condition
        cnt <= 0;         // Reset the counter to 0
        valid_out <= 0;   // Reset valid_out to 0
    end else begin
        // Step 3: Data handling and serialization logic
        if (cnt == 3) begin
            // Cycle 0: Load new data and reset counter
            data <= d;    // Load parallel input into data register
            cnt <= 0;     // Reset counter to 0 for next cycle
            valid_out <= 1; // Set valid_out to 1 indicating valid serial output
        end else begin
            // Cycle 1 to 3: Shift data and increment counter
            cnt <= cnt + 1; // Increment counter
            valid_out <= 0; // Set valid_out to 0 during shifts
            data <= {data[2:0], 1'b0}; // Shift data left
        end
    end
end

// Step 4: Assign the most significant bit of data register to dout
assign dout = data[3]; // Output the current MSB as the serial output

endmodule