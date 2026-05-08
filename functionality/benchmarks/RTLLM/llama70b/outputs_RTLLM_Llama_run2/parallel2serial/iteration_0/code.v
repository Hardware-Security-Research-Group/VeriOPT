module parallel2serial (
  input clk,
  input rst_n,
  input [3:0] d,
  output valid_out,
  output dout
);

// Step 2: Define the internal registers and wires
reg [3:0] data; // 4-bit register to store the parallel input data
reg [1:0] cnt; // 2-bit register to keep track of the current bit position
reg valid; // 1-bit register to indicate the availability of valid serial output

// Step 3: Implement the reset logic
always @(posedge clk or negedge rst_n) begin
  // Step 3: In the reset condition (~rst_n), reset the "cnt" register to 0 and the "valid" signal to 0
  if (~rst_n) begin
    cnt <= 0;
    valid <= 0;
  end else begin
    // Step 4: Implement the counter logic
    // If the "cnt" register is 3, indicating the last bit of the parallel input, reset the "cnt" register to 0 and set the "valid" signal to 1
    if (cnt == 3) begin
      cnt <= 0;
      valid <= 1;
      // Update the data register with the parallel input (d)
      data <= d;
    end else begin
      // Otherwise, increment the "cnt" register by 1 and set the "valid" signal to 0
      cnt <= cnt + 1;
      valid <= 0;
      // Step 5: Implement the data shifting logic
      // Shift the "data" register one bit to the left, with the most significant bit shifted to the least significant bit
      data <= {data[2:0], data[3]};
    end
  end
end

// Step 6: Implement the output logic
// Assign the most significant bit of the "data" register to the serial output "dout"
assign dout = data[3];
// Set the "valid_out" signal to the value of the "valid" signal
assign valid_out = valid;

endmodule