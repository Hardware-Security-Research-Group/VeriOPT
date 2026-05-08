module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 1: Define State Codes
localparam A = 3'b000;
localparam B = 3'b001;
localparam C = 3'b010;
localparam D = 3'b011;
localparam E = 3'b100;
localparam F = 3'b101;

// Step 2: Declare Registers for Current and Next State
reg [2:0] state, next_state;

// Step 1: State Transitions (State Table)
always @(*) begin
    // Default next_state to current state to handle latches
    next_state = state;
    case (state)
        A: begin
            if (w)
                next_state = B; // Transition from A to B
            else
                next_state = A; // Remain in A
        end
        B: begin
            if (w)
                next_state = C; // Transition from B to C
            else
                next_state = D; // Transition from B to D
        end
        C: begin
            if (w)
                next_state = E; // Transition from C to E
            else
                next_state = D; // Transition from C to D
        end
        D: begin
            if (w)
                next_state = F; // Transition from D to F
            else
                next_state = A; // Transition from D to A
        end
        E: begin
            if (w)
                next_state = E; // Remain in E
            else
                next_state = D; // Transition from E to D
        end
        F: begin
            if (w)
                next_state = C; // Transition from F to C
            else
                next_state = D; // Transition from F to D
        end
        default: next_state = A; // Default to state A
    endcase
end

// Step 2: State Register (State Flip-Flops)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= A; // Reset to state A
        z <= 0; // Ensure z is reset to 0
    end else begin
        state <= next_state; // Update state
    end
end

// Step 3: Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        z <= 0; // Reset z to 0
    end else begin
        case (state)
            E, F: z <= 1; // Set z to 1 in states E and F
            default: z <= 0; // Set z to 0 in other states
        endcase
    end
end

endmodule