module TopModule(
    input  clk,
    input  reset,
    input  s,
    input  w,
    output reg z
);

// Step 1: Define the states of the finite state machine (FSM)
reg [1:0] state; // 2 states: A (0) and B (1)
reg [1:0] next_state;

// Step 2: Determine the conditions for state transitions
always @(*) begin
    // In state A, the FSM remains in state A as long as s = 0
    // In state A, the FSM moves to state B when s = 1
    case(state)
        2'b00: begin // State A
            if (s) begin
                next_state = 2'b01; // Move to state B
            end else begin
                next_state = 2'b00; // Stay in state A
            end
        end
        2'b01: begin // State B
            next_state = 2'b01; // Stay in state B
        end
    endcase
end

// Step 3: Implement the state machine logic
reg [2:0] counter; // Counter for 3 clock cycles in state B
reg [2:0] w_count; // Counter for w = 1 in 3 clock cycles

always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the reset logic
        state <= 2'b00; // Reset state to A
        counter <= 3'b000; // Reset counter
        w_count <= 3'b000; // Reset w_count
    end else begin
        state <= next_state; // Update state
        if (state == 2'b01) begin // In state B
            if (counter == 3'b000) begin // Start of 3 clock cycles
                w_count <= 3'b000; // Reset w_count
            end
            counter <= counter + 1'b1; // Increment counter
            if (w) begin // Increment w_count if w = 1
                w_count <= w_count + 1'b1;
            end
            if (counter == 3'b100) begin // End of 3 clock cycles
                if (w_count == 3'b010 || w_count == 3'b100) begin // w = 1 in exactly 2 clock cycles
                    z <= 1'b1; // Set z to 1
                end else begin
                    z <= 1'b0; // Set z to 0
                end
                counter <= 3'b000; // Reset counter
            end
        end
    end
end

endmodule