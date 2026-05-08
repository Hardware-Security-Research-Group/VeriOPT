module TopModule (
    input  clk,
    input  reset,
    input  w,
    output reg z
);

// Step 1: Define state encoding using parameters
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 1: Declare registers for current and next state
reg [2:0] current_state, next_state;

// Step 1: State flip-flops with synchronous reset
always @(posedge clk) begin
    if (reset) begin
        current_state <= A; // Reset state to A
    end else begin
        current_state <= next_state; // Update current state
    end
end

// Step 2: State transition logic
always @(*) begin
    case (current_state)
        A: begin
            if (w) begin
                next_state = B; // Transition from A to B
            end else begin
                next_state = A; // Remain in A
            end
        end
        B: begin
            if (w) begin
                next_state = C; // Transition from B to C
            end else begin
                next_state = D; // Transition from B to D
            end
        end
        C: begin
            if (w) begin
                next_state = E; // Transition from C to E
            end else begin
                next_state = D; // Transition from C to D
            end
        end
        D: begin
            if (w) begin
                next_state = F; // Transition from D to F
            end else begin
                next_state = A; // Transition from D to A
            end
        end
        E: begin
            if (w) begin
                next_state = E; // Remain in E
            end else begin
                next_state = D; // Transition from E to D
            end
        end
        F: begin
            if (w) begin
                next_state = C; // Transition from F to C
            end else begin
                next_state = D; // Transition from F to D
            end
        end
        default: begin
            next_state = A; // Default state
        end
    endcase
end

// Step 3: FSM output logic
always @(*) begin
    case (current_state)
        E, F: z = 1; // Output 1 in states E and F
        default: z = 0; // Output 0 in other states
    endcase
end

endmodule