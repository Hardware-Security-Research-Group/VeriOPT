// Step 1: Declare the module and its ports
module parallel2serial (
  input clk,
  input rst_n,
  input [3:0] d,
  output reg valid_out,
  output reg dout
);

// Step 2: Define the internal registers and wires
reg [3:0] data; // data register to store the parallel input
reg [1:0] cnt; // counter register to keep track of the bit position

// Step 3: Implement the counter logic
always @(posedge clk or negedge rst_n) begin
  // Step 3a: Reset the counter if the reset signal is low
  if (!rst_n) begin
    cnt <= 0;
    valid_out <= 0;
  end 
  // Step 3b: If the counter is 3, reset the counter and set the valid signal to 1
  else if (cnt == 3) begin
    cnt <= 0;
    valid_out <= 1'b1;
    data <= d; // update the data register with the parallel input
  end 
  // Step 3c: Otherwise, increment the counter and set the valid signal to 0
  else begin
    cnt <= cnt + 1;
    valid_out <= 1'b0;
    // Shift the data register one bit to the left, with the most significant bit shifted to the least significant bit
    data <= {data[2:0], data[3]};
  end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
  // Step 4a: Assign the most significant bit of the data register to the serial output
  dout <= data[3];
end

// Step 5: No additional code required for this step, as the output logic has already been implemented

// Step 6: Implement the reset logic
always @(negedge rst_n) begin
  // Step 6a: Reset the data register and the counter to 0
  data <= 0;
  cnt <= 0;
  valid_out <= 0;
end

endmodule