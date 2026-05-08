// Step 1: Declare the module and its ports
module parallel2serial(
    input clk,
    input rst_n,
    input [3:0] d,
    output reg valid_out,
    output reg dout
);

// Step 2: Declare internal registers and wires
reg [1:0] cnt; // Counter register
reg [3:0] data; // Data register

// Step 3: Implement the counter logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset counter and data register
        cnt <= 0;
        data <= 0;
        valid_out <= 0; // Reset valid_out signal
    end else if (cnt == 3) begin
        // Update data register and reset counter
        data <= d;
        cnt <= 0;
        valid_out <= 1; // Set valid_out signal to 1
    end else begin
        // Increment counter and shift data register
        cnt <= cnt + 1;
        valid_out <= 0; // Reset valid_out signal
        data <= {data[2:0], data[3]}; // Shift data register
    end
end

// Step 4: Implement the output logic
// Assign the most significant bit of the data register to the serial output
always @(posedge clk) begin
    // Step 5: Implement the output logic for dout
    case (cnt)
        0: begin
            // Output the most significant bit
            dout <= d[3];
        end
        1: begin
            // Output the second most significant bit
            dout <= d[2];
        end
        2: begin
            // Output the third most significant bit
            dout <= d[1];
        end
        3: begin
            // Output the least significant bit
            dout <= d[0];
        end
    endcase
end

endmodule