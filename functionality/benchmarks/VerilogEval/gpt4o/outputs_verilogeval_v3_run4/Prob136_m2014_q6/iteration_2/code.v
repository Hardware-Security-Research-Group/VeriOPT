module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Parameters for each state
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Registers to hold current and next state
reg [2:0] state, next_state;

// Step 1: Synchronous Reset and State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Use synchronous reset to ensure state is initialized to A
        state <= A;
    end else begin
        // Update current state to next state on clock edge
        state <= next_state;
    end
end

// Step 2: Next State Logic
always @(*) begin
    case (state)
        A: begin
            // From A, transition to B on w == 0, stay in A on w == 1
            next_state = (w == 0) ? B : A;
        end
        B: begin
            // From B, transition to C on w == 0, transition to D on w == 1
            next_state = (w == 0) ? C : D;
        end
        C: begin
            // From C, transition to E on w == 0, transition to D on w == 1
            next_state = (w == 0) ? E : D;
        end
        D: begin
            // From D, transition to F on w == 0, transition to A on w == 1
            next_state = (w == 0) ? F : A;
        end
        E: begin
            // From E, stay in E on w == 0, transition to D on w == 1
            next_state = (w == 0) ? E : D;
        end
        F: begin
            // From F, transition to C on w == 0, transition to D on w == 1
            next_state = (w == 0) ? C : D;
        end
        default: begin
            // Default case, reset to A
            next_state = A;
        end
    endcase
end

// Step 3: Output Logic
always @(*) begin
    // Set z = 1 when in states E or F, otherwise z = 0
    case (state)
        E, F: z = 1;
        default: z = 0;
    endcase
end

endmodule