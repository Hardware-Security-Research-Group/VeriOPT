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
    end else begin
        // Increment counter
        cnt <= cnt + 1;
    end
end

// Step 4: Implement the data register logic
// Shift the data register to the right after each clock cycle
always @(posedge clk) begin
    if (cnt == 3) begin
        // Load new data into the data register
        data <= d;
    end else begin
        // Shift the data register to the right
        data <= {data[2:0], 1'b0}; // Fix: Shift data register
    end
end

// Step 5: Implement the output logic
// Assign the current bit of the data register to the serial output
always @(posedge clk) begin
    case (cnt)
        0: begin
            // Output the most significant bit
            dout <= data[3]; // Fix: Output the most significant bit
            valid_out <= 1; // Fix: Set valid_out to 1 when cnt is 0
        end
        1: begin
            // Output the second most significant bit
            dout <= data[2]; // Fix: Output the second most significant bit
            valid_out <= 0; // Fix: Set valid_out to 0 when cnt is not 0
        end
        2: begin
            // Output the third most significant bit
            dout <= data[1]; // Fix: Output the third most significant bit
            valid_out <= 0; // Fix: Set valid_out to 0 when cnt is not 0
        end
        3: begin
            // Output the least significant bit
            dout <= data[0]; // Fix: Output the least significant bit
            valid_out <= 0; // Fix: Set valid_out to 0 when cnt is not 0
        end
    endcase
    // Fix: Set valid_out to 1 when cnt is 0 and dout is valid
    if (cnt == 0) begin
        valid_out <= 1;
    end else begin
        valid_out <= 0;
    end
end

endmodule