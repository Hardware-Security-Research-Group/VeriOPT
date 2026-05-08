module TopModule(
  input clk,
  input reset,
  input w,
  output reg z
);

// Step 6: Define the parameters and variables
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;
parameter E = 2'b100;
parameter F = 2'b101;

reg [1:0] current_state;
reg [1:0] next_state;

// Step 3: Implement the state table
always @(*) begin
  // Implement the state transitions based on the current state and input w
  case (current_state)
    A: begin
      if (w) next_state = B;
      else next_state = A;
    end
    B: begin
      if (w) next_state = C;
      else next_state = D;
    end
    C: begin
      if (w) next_state = E;
      else next_state = D;
    end
    D: begin
      if (w) next_state = F;
      else next_state = A;
    end
    E: begin
      if (w) next_state = E;
      else next_state = D;
    end
    F: begin
      if (w) next_state = C;
      else next_state = D;
    end
  endcase
end

// Step 4: Implement the state flip-flops
always @(posedge clk or posedge reset) begin
  if (reset) begin
    // Reset the state to A when reset is high
    current_state <= A;
  end else begin
    // Update the current state based on the next state
    current_state <= next_state;
  end
end

// Step 5: Implement the output logic
always @(*) begin
  // Determine the output z based on the current state
  case (current_state)
    A: z = 0;
    B: z = 0;
    C: z = 0;
    D: z = 0;
    E: z = 1;
    F: z = 1;
  endcase
end

endmodule