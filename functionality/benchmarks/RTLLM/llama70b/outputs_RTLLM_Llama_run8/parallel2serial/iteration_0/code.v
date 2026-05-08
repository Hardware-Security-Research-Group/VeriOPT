// Step 1: Declare the Module and Parameters
module parallel2serial(
    input clk,
    input rst_n,
    input [3:0] d,
    output reg valid_out,
    output reg dout
);

// Step 2: Define Internal Registers and Wires
reg [3:0] data; // Register to hold the parallel input for conversion
reg [1:0] cnt;  // Counter register to track the bits being converted

// Step 3: Implement the Counter Logic
always @(posedge clk or negedge rst_n) begin
    // Step 7: Implement the Reset Logic
    if (!rst_n) begin
        // Reset all registers to their initial states
        cnt <= 0;
        data <= 0;
        valid_out <= 0;
    end else if (cnt == 3) begin
        // Reset cnt to 0 when it reaches 3 (end of a conversion cycle)
        cnt <= 0;
        // Update data with the new parallel input d
        data <= d;
        valid_out <= 1; // Set valid_out to 1 for valid serial output
    end else begin
        // Increment cnt on each clock cycle
        cnt <= cnt + 1;
        // Shift data one bit to the left
        data <= {data[2:0], data[3]};
        valid_out <= 0; // Set valid_out to 0 otherwise
    end
end

// Step 6: Implement the Serial Output Logic
always @(posedge clk) begin
    // Assign the most significant bit of data to dout
    dout <= data[3];
end

endmodule