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
        dout <= 0; // Reset dout
    end else if (cnt == 3) begin
        // Reset cnt to 0 when it reaches 3 (end of a conversion cycle)
        cnt <= 0;
        // Update data with the new parallel input d
        data <= d;
    end else begin
        // Increment cnt on each clock cycle
        cnt <= cnt + 1;
    end
end

// Step 4: Implement the Data Shifting Logic
always @(posedge clk) begin
    // Step 5: Implement the Valid Signal Logic
    // Fix: Assign the most significant bit of data to dout when cnt is 0
    if (cnt == 0) begin
        dout <= data[3];
        // Fix: Set valid_out to 1 for the most significant bit
        valid_out <= 1;
    end else if (cnt == 1) begin
        // Fix: Assign the second most significant bit of data to dout when cnt is 1
        dout <= data[2];
        // Fix: Set valid_out to 0 for the remaining bits
        valid_out <= 0;
    end else if (cnt == 2) begin
        // Fix: Assign the third most significant bit of data to dout when cnt is 2
        dout <= data[1];
        // Fix: Set valid_out to 0 for the remaining bits
        valid_out <= 0;
    end else if (cnt == 3) begin
        // Fix: Assign the least significant bit of data to dout when cnt is 3
        dout <= data[0];
        // Fix: Set valid_out to 0 for the remaining bits
        valid_out <= 0;
    end else begin
        // Fix: Do not output any data when cnt is not in the range 0-3
        dout <= 0;
        // Fix: Set valid_out to 0 when not outputting data
        valid_out <= 0;
    end
end

endmodule