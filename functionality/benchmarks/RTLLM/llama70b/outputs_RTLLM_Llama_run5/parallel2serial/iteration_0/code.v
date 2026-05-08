// Module declaration with input and output ports
module parallel2serial(
    input clk,
    input rst_n,
    input [3:0] d,
    output reg valid_out,
    output reg dout
);

// Define internal registers and wires
reg [3:0] data;
reg [1:0] cnt;

// Step 3: Implement the counter logic
always @(posedge clk or negedge rst_n) begin
    // Step 5: Implement the reset logic
    if (!rst_n) begin // reset logic
        // Reset all internal registers and signals to their initial values
        cnt <= 0;
        data <= 0;
        valid_out <= 0;
        dout <= 0;
    end else if (cnt == 3) begin // last bit of parallel input
        // Update the data register with the parallel input and reset the counter
        data <= d;
        cnt <= 0;
        valid_out <= 1;
    end else begin // increment counter and shift data
        // Increment the counter and shift the data register one bit to the left
        cnt <= cnt + 1;
        valid_out <= 0;
        // Shift the data register one bit to the left, with the most significant bit shifted to the least significant bit
        data <= {data[2:0], data[3]};
    end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
    // Assign the most significant bit of the data register to the serial output
    dout <= data[3];
end

endmodule