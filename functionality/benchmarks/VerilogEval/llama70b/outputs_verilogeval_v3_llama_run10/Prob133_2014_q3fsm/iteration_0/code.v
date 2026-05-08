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
parameter D = 2'b11; // State D (checking count of w = 1)

reg [1:0] state; // Current state of the FSM
reg [1:0] nextState; // Next state of the FSM

// Step 3: Define the State Transitions
// Define the state transitions based on the input signals s and w
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset condition: set the initial state to A
        state <= A;
    end else begin
        // Transition from State A to State B when s = 1
        if (state == A && s) begin
            state <= B;
        end
        // Transition from State B to State C
        else if (state == B) begin
            state <= C;
        end
        // Transition from State C to State D
        else if (state == C) begin
            state <= D;
        end
        // Transition from State D to State B or State A
        else if (state == D) begin
            if (s) begin
                state <= B;
            end else begin
                state <= A;
            end
        end
    end
end

// Step 4: Implement the FSM Logic
// Use a case statement to implement the FSM logic
reg [2:0] count; // Count of w = 1 in the previous three clock cycles
reg [1:0] counter; // Counter to track the number of clock cycles since entering State B
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset condition: reset the count and counter
        count <= 0;
        counter <= 0;
    end else begin
        case (state)
            A: begin
                // State A: reset the count and counter
                count <= 0;
                counter <= 0;
            end
            B: begin
                // State B: reset the count and counter
                count <= 0;
                counter <= 0;
            end
            C: begin
                // State C: increment the counter and count w = 1
                counter <= counter + 1;
                if (w) begin
                    count <= count + 1;
                end
                if (counter == 3) begin
                    // Transition to State D
                    counter <= 0;
                end
            end
            D: begin
                // State D: check the count of w = 1
                if (count == 2) begin
                    // Set z to 1 if the count of w = 1 is exactly two
                    z <= 1;
                end else begin
                    // Set z to 0 otherwise
                    z <= 0;
                end
            end
        endcase
    end
end

// Step 5: Add Counters and Registers as Needed
// Counters and registers are already added in the previous steps

// Step 6: Implement the Output Logic
// Output logic is already implemented in the previous steps

endmodule