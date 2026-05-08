module TopModule(
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// step2: Define the states of the FSM as enumeration values
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// step2: Declare the current_state register
reg [1:0] current_state;

// step2: Declare the w_count register
reg [1:0] w_count;

// step1: Implement the initial state of the FSM
initial current_state = A;

// step3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // step6: Implement the reset logic
    if (reset) begin
        current_state <= A;
        w_count <= 0;
        z <= 0;
    end else begin
        // step3: In state A, if s = 1, transition to state B
        if (current_state == A && s) begin
            current_state <= B;
            w_count <= 0;
        end
        // step3: In state B, examine the value of w in the next three clock cycles
        else if (current_state == B) begin
            // step4: Implement the logic to count the number of w = 1 in the next three clock cycles
            if (w) begin
                w_count <= w_count + 1;
            end
            // step5: Implement the logic to set the output z
            if (w_count == 2) begin
                z <= 1;
            end else begin
                z <= 0;
            end
            // step3: Transition to state C after three clock cycles
            if (w_count == 3) begin
                current_state <= C;
                w_count <= 0;
            end
        end
        // step3: In state C, reset the w_count and transition back to state B
        else if (current_state == C) begin
            current_state <= B;
            w_count <= 0;
        end
    end
end

// step7: Assign the output z to the z port (already done in the always block)

endmodule