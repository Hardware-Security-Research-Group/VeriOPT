module TopModule(
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Step 1: Define the module interface
// Module name is TopModule
// Input ports: clk, reset, s, w
// Output port: z

// Step 2: Determine the states of the finite state machine
// Define the states
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Define the state transitions
reg [1:0] state;
reg [1:0] next_state;

// Step 4: Implement the logic to count the number of w = 1 in three clock cycles
reg [1:0] counter;
reg [1:0] next_counter;

// Step 5: Implement the logic to set the output z
reg next_z;

// Step 6: Implement the reset logic
// Reset the state machine to state A when reset is high
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 6: Reset the state machine to state A
        state <= A;
        counter <= 0;
        z <= 0;
    end else begin
        // Step 3: Define the state transitions
        state <= next_state;
        counter <= next_counter;
        z <= next_z;
    end
end

// Step 3: Define the state transitions
always @(*) begin
    // Step 2: Determine the states of the finite state machine
    // Initial state is A
    case (state)
        A: begin
            // Step 3: Define the state transitions
            // Transition to state B when s = 1
            if (s) begin
                next_state = B;
                next_counter = 0;
                next_z = 0;
                // Fix: Transition to state B when s = 1
            end else begin
                next_state = A;
                next_counter = 0;
                next_z = 0;
            end
        end
        B: begin
            // Ignore input s after state A to B transition
            // Fix: Ignore input s after state A to B transition
            if (counter == 0) begin
                if (w) begin
                    next_counter = counter + 1;
                    next_state = B;
                    next_z = 0;
                end else begin
                    next_counter = counter;
                    next_state = B;
                    next_z = 0;
                end
            end else if (counter == 1) begin
                if (w) begin
                    next_counter = counter + 1;
                    next_state = B;
                    next_z = 0;
                end else begin
                    next_counter = counter;
                    next_state = B;
                    next_z = 0;
                end
            end else if (counter == 2) begin
                if (w) begin
                    next_counter = counter + 1;
                    next_state = B;
                    next_z = 0;
                end else begin
                    next_counter = 0;
                    next_state = C;
                    next_z = 1;
                    // Fix: Set output z to 1 when counter value is 2 after three clock cycles
                end
            end else if (counter == 3) begin
                next_counter = 0;
                next_state = D;
                next_z = 0;
                // Fix: Reset counter to 0 when state transitions from B to D
            end
        end
        C: begin
            next_state = D;
            next_counter = 0;
            next_z = 1;
            // Fix: Reset counter to 0 when state transitions from B to C
        end
        D: begin
            next_state = A;
            next_counter = 0;
            next_z = 0;
        end
    endcase
end

endmodule