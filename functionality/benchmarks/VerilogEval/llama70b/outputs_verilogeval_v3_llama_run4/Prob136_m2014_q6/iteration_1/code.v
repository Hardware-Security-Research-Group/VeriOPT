// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  reset,
    input  w,
    output reg z
);

// Step 2: Define the states and state transitions
// Define the states
parameter A = 2'd0;
parameter B = 2'd1;
parameter C = 2'd2;
parameter D = 2'd3;
parameter E = 2'd4;
parameter F = 2'd5;

// Step 3: Choose a state encoding
// Using binary encoding for states

// Step 4: Implement the state machine logic
// Define the current state and next state
reg [1:0] current_state;
reg [1:0] next_state;

// Step 5: Implement the state machine logic
// Implement the state machine logic
// Fix: Synchronize the reset signal with the clock signal
reg reset_sync;
always @(posedge clk) begin
    // Fix: Update the reset_sync signal on the positive edge of the clock
    reset_sync <= reset;
end

always @(posedge clk) begin
    // Step 6: Implement the reset logic
    // Fix: Use the synchronized reset signal instead of the original reset signal
    if (reset_sync) begin
        current_state <= A; // Reset the state machine to the initial state (A)
    end else begin
        current_state <= next_state; // Update the current state
    end
end

// Step 7: Implement the next state logic
always @(*) begin
    case (current_state)
        A: begin
            // Step 4: Implement the state transitions
            if (~w) begin
                next_state <= B; // Transition from A to B
            end else begin
                next_state <= A; // Stay in state A
            end
        end
        B: begin
            if (~w) begin
                next_state <= C; // Transition from B to C
            end else begin
                next_state <= D; // Transition from B to D
            end
        end
        C: begin
            if (~w) begin
                next_state <= E; // Transition from C to E
            end else begin
                next_state <= D; // Transition from C to D
            end
        end
        D: begin
            if (~w) begin
                next_state <= F; // Transition from D to F
            end else begin
                next_state <= A; // Transition from D to A
            end
        end
        E: begin
            if (w) begin
                next_state <= E; // Stay in state E
            end else begin
                next_state <= D; // Transition from E to D
            end
        end
        F: begin
            if (w) begin
                next_state <= F; // Stay in state F
            end else begin
                next_state <= C; // Transition from F to C
            end
        end
    endcase
end

// Step 8: Implement the output logic
// Implement the output logic
always @(*) begin
    case (current_state)
        A: z <= 0; // Output 0 in state A
        B: z <= 0; // Output 0 in state B
        C: z <= 0; // Output 0 in state C
        D: z <= 0; // Output 0 in state D
        E: z <= 1; // Output 1 in state E
        F: z <= 1; // Output 1 in state F
    endcase
end

endmodule