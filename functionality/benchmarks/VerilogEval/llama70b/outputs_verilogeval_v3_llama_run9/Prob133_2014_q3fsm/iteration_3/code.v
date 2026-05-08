module TopModule(
    input  clk,
    input  reset,
    input  s,
    input  w,
    output reg z
);

// Step 1: Define the states and transitions of the finite state machine (FSM)
parameter A = 2'b00;
parameter B = 2'b01;

reg [1:0] state;
reg [1:0] next_state;

// Step 2: Determine the conditions for setting the output z
reg [2:0] counter;
reg w_count;

reg in_state_b;

// Step 4: Implement the FSM using Verilog
always @(posedge clk or posedge reset) begin
    // Step 5: Handle the reset condition
    if (reset) begin
        // Fix: Reset all internal states to their initial values when reset is high
        state <= A;
        counter <= 0;
        w_count <= 0;
        z <= 0;
        in_state_b <= 0;
    end else begin
        // Step 1: Define the states and transitions of the finite state machine (FSM)
        case (state)
            A: begin
                // Transition from A to B
                // Fix: Ignore input 's' after the state A to B transition
                if (s && !in_state_b) begin
                    state <= B;
                    w_count <= 0;
                    counter <= 1;
                    in_state_b <= 1;
                    // Fix: Set z to 0 when transitioning from A to B
                    z <= 0;
                end else if (s && in_state_b) begin
                    // Fix: Ignore input 's' when already in state B
                    state <= B;
                end else begin
                    state <= A;
                    // Fix: Reset in_state_b when in state A
                    in_state_b <= 0;
                end
            end
            B: begin
                // Count the number of times w = 1 in three clock cycles
                if (w) begin
                    w_count <= w_count + 1;
                end
                counter <= counter + 1;
                if (counter == 3) begin
                    state <= A;
                    in_state_b <= 0;
                    // Fix: Set z based on the count of w
                    if (w_count == 2) begin
                        z <= 1;
                    end else begin
                        z <= 0;
                    end
                    // Fix: Reset w_count and counter
                    w_count <= 0;
                    counter <= 0;
                end else begin
                    state <= B;
                end
            end
        endcase
    end
end

endmodule