module parallel2serial (
  input clk,
  input rst_n,
  input [3:0] d,
  output reg valid_out,
  output reg dout
);

// Step 1: Declare internal registers and wires
reg [3:0] data;
reg [1:0] cnt;
reg valid;

// Step 2: Implement the counter logic
always @(posedge clk or negedge rst_n) begin
  if (!rst_n) begin
    // Reset counter and validity
    cnt <= 0;
    valid <= 0;
    data <= 0;
  end else begin
    // Step 3: Implement the counter logic
    if (cnt == 3) begin
      // Update data register and reset counter
      data <= d;
      cnt <= 0;
      valid <= 1;
    end else if (cnt == 0 && d != 0) begin
      // Initialize data register and set counter
      data <= d;
      cnt <= 1;
      valid <= 0;
    end else begin
      // Increment counter and shift data
      cnt <= cnt + 1;
      valid <= 0;
      data <= {data[2:0], data[3]};
    end
  end
end

// Step 4: Implement the output logic
always @(*) begin
  // Assign most significant bit of data to dout
  dout = data[3];
  // Assign validity to valid_out
  valid_out = valid;
end

endmodule