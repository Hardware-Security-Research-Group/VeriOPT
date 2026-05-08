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
    end else begin
        if (cnt == 3) begin // last bit of parallel input
            // Reset the counter
            cnt <= 0;
            // Fix: Set valid_out to 0 for the last bit of the parallel input
            valid_out <= 0;
        end else begin // increment counter and shift data
            // Increment the counter
            cnt <= cnt + 1;
            // Fix: Set valid_out to 1 for the first bit of the parallel input
            valid_out <= (cnt == 1) ? 1 : 0;
        end
    end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
    if (rst_n) begin
        if (cnt == 0) begin
            // Fix: Update the data register with the new value of d when cnt is 0
            data <= d;
        end else begin
            // Fix: Shift the data register one bit to the right
            data <= {data[2:0], 1'b0};
        end
        // Fix: Use cnt to select the correct bit of the data register
        case (cnt)
            0: begin
                // Fix: Assign the most significant bit of the data register to the serial output
                dout <= data[3];
            end
            1: begin
                // Fix: Assign the second most significant bit of the data register to the serial output
                dout <= data[2];
            end
            2: begin
                // Fix: Assign the third most significant bit of the data register to the serial output
                dout <= data[1];
            end
            3: begin
                // Fix: Assign the least significant bit of the data register to the serial output
                dout <= data[0];
            end
        endcase
    end
end

endmodule