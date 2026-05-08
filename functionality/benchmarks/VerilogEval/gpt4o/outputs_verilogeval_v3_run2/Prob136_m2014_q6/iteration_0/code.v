module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: Define state parameters for A, B, C, D, E, F
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 3: Declare registers for current state and next state
reg [2:0] current_state, next_state;

// Step 4: Implement an always block for state transition on the positive edge of the clock or active low reset
always @(posedge clk or posedge reset) begin
    // Substep 4a: If reset is active, set the current state to A
    if (reset) begin
        current_state <= A;
    end else begin
        // Substep 6: Assign the next state to the current state at the end of the clock cycle
        current_state <= next_state;
    end
end

// Step 4b: Use a case statement to define state transitions based on the current state and input `w`
always @(*) begin
    case (current_state)
        A: begin
            if (w) next_state = A;
            else next_state = B;
        end
        B: begin
            if (w) next_state = D;
            else next_state = C;
        end
        C: begin
            if (w) next_state = D;
            else next_state = E;
        end
        D: begin
            if (w) next_state = A;
            else next_state = F;
        end
        E: begin
            if (w) next_state = D;
            else next_state = E;
        end
        F: begin
            if (w) next_state = D;
            else next_state = C;
        end
        default: next_state = A; // Default case to handle unexpected states
    endcase
end

// Step 5: Implement output logic to update `z` based on the current state
always @(*) begin
    case (current_state)
        E, F: z = 1;
        default: z = 0;
    endcase
end

endmodule