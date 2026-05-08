module TopModule(
    input  clk,
    input  reset,
    input  s,
    input  w,
    output reg z
);

// Step 1: Define the Module Interface
// Module name is TopModule with input and output ports: clk, reset, s, w, and z

// Step 2: Determine the Finite State Machine (FSM) States
// Define the states of the FSM
parameter A = 2'b00; // State A (reset state)
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C (counting w = 1)

reg [1:0] state; // Current state of the FSM
reg [1:0] nextState; // Next state of the FSM

// Step 3: Define the State Transitions
// Define the state transitions based on the input signals s and w
reg [2:0] count; // Count of w = 1 in the previous three clock cycles
reg [1:0] counter; // Counter to track the number of clock cycles since entering State B

always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset condition: reset the state, count, and counter
        // Fix: Reset the z output to 0 when the reset signal is high
        state <= A;
        count <= 0;
        counter <= 0;
        z <= 0; // Reset z to 0
    end else begin
        // Transition from State A to State B when s = 1
        case (state)
            A: begin
                // Fix: Ignore the s input after the state A to B transition
                if (s) begin
                    state <= B;
                end else begin
                    state <= A;
                end
            end
            B: begin
                state <= C;
            end
            C: begin
                if (counter == 3) begin
                    if (count == 2) begin
                        // Fix: Set z to 1 when the count of w = 1 is exactly two
                        z <= 1;
                    end else begin
                        // Fix: Set z to 0 otherwise
                        z <= 0;
                    end
                    state <= B;
                end else begin
                    state <= C;
                end
            end
        endcase
    end
end

// Step 4: Implement the FSM Logic
// Implement the logic for counting w = 1 in the previous three clock cycles
always @(posedge clk) begin
    if (state == C) begin
        // Count w = 1 in the previous three clock cycles
        // Fix: Increment the counter and count w = 1
        counter <= counter + 1;
        if (w) begin
            count <= count + 1;
        end
    end else begin
        // Reset the count and counter
        count <= 0;
        counter <= 0;
    end
end

// Step 5: Add Counters and Registers as Needed
// Counters and registers are already added in the previous steps

// Step 6: Implement the Output Logic
// Output logic is already implemented in the previous steps

endmodule