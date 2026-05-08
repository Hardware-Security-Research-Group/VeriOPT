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

// Step 3: Implement the counter and data register logic
always @(posedge clk or negedge rst_n) begin
  // Step 3a: Reset the counter and data register if the reset signal is low
  if (!rst_n) begin
    cnt <= 0;
    data <= 0;
    valid_out <= 0;
    dout <= 0; // Reset the output
  end 
  // Step 3b: If the counter is 0, update the data register with the new input
  else if (cnt == 0) begin
    // Fix: Update the data register with the new input
    data <= d; 
    cnt <= 1;
    valid_out <= 1'b1; // Set valid_out to 1 when the counter is 
  end 
  // Step 3c: Otherwise, increment the counter and shift the data register
  else begin
    // Fix: Check if the counter is equal to 4 and reset it to 0
    if (cnt == 4) begin
      cnt <= 0; // Reset the counter to 0 when it reaches 4
      valid_out <= 1'b1; // Set valid_out to 1 when the counter is 4
    end else begin
      cnt <= cnt + 1;
      valid_out <= 1'b0; // Set valid_out to 0 when the counter is not 
    end
  end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
  // Step 4a: Assign the most significant bit of the data register to the serial output
  // Fix: Use a case statement to assign the correct bit of the data register to the serial output
  case (cnt)
    1: begin
      // Fix: Assign the most significant bit of the data register to the serial output
      dout <= data[3];
    end
    2: begin
      // Fix: Assign the second most significant bit of the data register to the serial output
      dout <= data[2];
    end
    3: begin
      // Fix: Assign the third most significant bit of the data register to the serial output
      dout <= data[1];
    end
    default: begin
      // Fix: Assign the least significant bit of the data register to the serial output
      dout <= data[0];
      // valid_out <= 1'b1; // Removed this line as it's not necessary
    end
  endcase
end

endmodule