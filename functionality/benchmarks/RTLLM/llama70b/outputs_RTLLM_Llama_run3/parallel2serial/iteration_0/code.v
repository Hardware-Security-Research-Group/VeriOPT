module parallel2serial(
    input clk,
    input rst_n,
    input [3:0] d,
    output valid_out,
    output dout
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the internal registers and signals
reg [3:0] data; // 4-bit register to store the parallel input data
reg [1:0] cnt; // 2-bit register to keep track of the current bit position
reg valid; // 1-bit signal to indicate the availability of valid serial output

// Step 3: Implement the reset logic
always @(posedge clk or negedge rst_n) begin
    // If the reset signal (rst_n) is low, reset the registers and signals
    if (!rst_n) begin
        // Step 3a: Reset the data register to 0
        data <= 4'd0;
        // Step 3b: Reset the cnt register to 0
        cnt <= 2'd0;
        // Step 3c: Reset the valid signal to 0
        valid <= 1'd0;
    end else begin
        // Step 4: Implement the counter logic
        if (cnt == 2'd3) begin
            // Step 4a: Update the data register with the parallel input (d)
            data <= d;
            // Step 4b: Reset the cnt register to 0
            cnt <= 2'd0;
            // Step 4c: Set the valid signal to 1
            valid <= 1'd1;
        end else begin
            // Step 4d: Increment the cnt register by 1
            cnt <= cnt + 1'd1;
            // Step 4e: Set the valid signal to 0
            valid <= 1'd0;
            // Step 4f: Shift the data register one bit to the left
            data <= {data[2:0], data[3]};
        end
    end
end

// Step 5: Implement the output logic
// Step 5a: Assign the most significant bit of the data register to the serial output (dout)
assign dout = data[3];
// Step 5b: Set the valid_out signal to the value of the valid signal
assign valid_out = valid;

endmodule