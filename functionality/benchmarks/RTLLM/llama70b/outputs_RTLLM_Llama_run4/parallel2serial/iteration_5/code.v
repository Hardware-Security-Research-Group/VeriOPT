module parallel2serial (
  input clk,
  input rst_n,
  input [3:0] d,
  output reg valid_out,
  output reg dout
);

reg [3:0] data;
reg [1:0] cnt;

// Step 1: Implement the counter logic and data register logic
always @(posedge clk or negedge rst_n) begin
  if (!rst_n) begin
    // Reset counter and data register
    cnt <= 0;
    data <= 0;
  end else begin
    // Step 2: Implement the counter logic
    if (cnt == 0) begin
      // Initialize data register and set counter
      // Fix: Update data register with new input d
      data <= d;
      cnt <= 1;
    end else if (cnt == 4) begin
      // Reset counter
      cnt <= 0;
      // Fix: Update data register with new input d
      data <= d;
    end else begin
      // Increment counter
      cnt <= cnt + 1;
    end
  end
end

// Step 3: Implement the output logic
always @(*) begin
  // Assign bit of data to dout based on cnt
  case (cnt)
    1: begin
      // Fix: Set valid_out to 1 when the most significant bit is output
      dout = data[3];
      valid_out = 1;
    end
    2: begin
      // Fix: Set valid_out to 0 for the remaining bits
      dout = data[2];
      valid_out = 0;
    end
    3: begin
      // Fix: Output the third bit of data
      dout = data[1];
      valid_out = 0;
    end
    4: begin
      // Fix: Output the least significant bit of data
      dout = data[0];
      valid_out = 0;
    end
    default: begin
      // Fix: Set valid_out to 0 when no bit is being output
      dout = 0;
      valid_out = 0;
    end
  endcase
end

endmodule