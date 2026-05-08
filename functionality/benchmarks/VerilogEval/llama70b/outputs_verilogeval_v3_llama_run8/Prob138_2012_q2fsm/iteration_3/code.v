module TopModule(
  input clk,
  input reset,
  input w,
  output reg z
);

// Step 6: Define the parameters and variables
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

reg [2:0] current_state;
reg [2:0] next_state;

// Fix 1: Synchronize the reset signal with the clock
reg reset_sync;
always @(posedge clk) begin
  reset_sync <= reset; // Synchronize the reset signal with the clock
end
// Fix 2: Initialize the reset_sync signal to 0 at the beginning of the simulation
initial begin
  reset_sync = 0; // Initialize the reset_sync signal to 0
end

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
    default: next_state = A;
  endcase
end

// Step 4: Implement the state flip-flops
always @(posedge clk) begin
  if (reset_sync) begin // Use the synchronized reset signal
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
    default: z = 0;
  endcase
end

endmodule