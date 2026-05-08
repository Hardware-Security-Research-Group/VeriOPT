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
        valid_out <= 1; // Set valid_out to 1 for valid serial output
    end else begin
        // Increment cnt on each clock cycle
        cnt <= cnt + 1;
        // Do not update valid_out here, it will be handled in the next always block
    end
end

// Step 4: Implement the Data Shifting Logic
always @(posedge clk) begin
    // Step 5: Implement the Valid Signal Logic
    if (valid_out) begin
        // Assign the most significant bit of data to dout when valid_out is 1
        dout <= data[3];
    end else if (cnt == 1) begin
        // Assign the second most significant bit of data to dout when cnt is 1
        dout <= data[2];
    end else if (cnt == 2) begin
        // Assign the third most significant bit of data to dout when cnt is 2
        dout <= data[1];
    end else if (cnt == 3) begin
        // Assign the least significant bit of data to dout when cnt is 3
        dout <= data[0];
    end else begin
        // Do not output any data when cnt is not in the range 1-3
        dout <= 0;
    end
    // Update valid_out to 0 after the first bit is output
    if (cnt == 1) begin
        // Set valid_out to 0 after the first bit is output
        valid_out <= 0;
    end else if (cnt == 0) begin
        // Set valid_out to 1 when cnt is 0, indicating a new conversion cycle
        valid_out <= 1;
    end
end

endmodule