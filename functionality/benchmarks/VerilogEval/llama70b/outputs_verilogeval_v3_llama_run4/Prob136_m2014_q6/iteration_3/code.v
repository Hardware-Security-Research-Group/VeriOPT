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

// Fix: Synchronize the reset signal with the clock signal
// This is done to ensure that the reset signal only affects the state machine during a clock cycle
reg reset_sync;
always @(posedge clk) begin
    // Fix: Update the reset_sync signal on the positive edge of the clock
    // This ensures that the reset signal is synchronized with the clock signal
    reset_sync <= reset;
end

always @(posedge clk) begin
    // Step 6: Implement the reset logic
    // Fix: Use the synchronized reset signal instead of the original reset signal
    // This ensures that the state machine is reset only when the reset_sync signal is active
    if (reset_sync) begin
        // Fix: Reset the state machine to the initial state (A) when the reset signal is active
        current_state <= A;
        next_state <= A;
    end else begin
        // Fix: Update the next state based on the current state and the input w
        case (current_state)
            A: begin
                // Step 4: Implement the state transitions
                if (~w) begin
                    // Fix: Transition from A to B when w is 0
                    next_state <= B;
                end else begin
                    // Fix: Stay in state A when w is 1
                    next_state <= A;
                end
            end
            B: begin
                if (~w) begin
                    // Fix: Transition from B to C when w is 0
                    next_state <= C;
                end else begin
                    // Fix: Transition from B to D when w is 1
                    next_state <= D;
                end
            end
            C: begin
                if (~w) begin
                    // Fix: Transition from C to E when w is 0
                    next_state <= E;
                end else begin
                    // Fix: Transition from C to D when w is 1
                    next_state <= D;
                end
            end
            D: begin
                if (~w) begin
                    // Fix: Transition from D to F when w is 0
                    next_state <= F;
                end else begin
                    // Fix: Transition from D to A when w is 1
                    next_state <= A;
                end
            end
            E: begin
                if (w) begin
                    // Fix: Stay in state E when w is 1
                    next_state <= E;
                end else begin
                    // Fix: Transition from E to D when w is 0
                    next_state <= D;
                end
            end
            F: begin
                if (w) begin
                    // Fix: Stay in state F when w is 1
                    next_state <= F;
                end else begin
                    // Fix: Transition from F to C when w is 0
                    next_state <= C;
                end
            end
        endcase
        // Fix: Update the current state with the next state
        current_state <= next_state;
    end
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