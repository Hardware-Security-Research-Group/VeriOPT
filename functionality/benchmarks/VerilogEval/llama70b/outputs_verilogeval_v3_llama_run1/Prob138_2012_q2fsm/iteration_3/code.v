// Step 1: Define the module and its interface
module TopModule(
    input  clk,        // clock signal
    input  reset,      // reset signal
    input  w,          // input signal
    output reg z        // output signal
);

// Step 2: Define the state machine
// State codes: A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

reg [2:0] current_state;  // current state
reg [2:0] next_state;     // next state

// Step 3: Implement the state table
always @(posedge clk or posedge reset) begin
    // Step 4: Implement the state flip-flops
    if (reset) begin
        current_state <= A;  // reset to state A
    end else begin
        current_state <= next_state;  // update current state
    end
end

// Step 5: Implement the state transitions
always @(*) begin
    // Step 6: Define the parameters and variables
    case (current_state)
        A: begin
            if (w) begin
                next_state = B;  // transition to state B
            end else begin
                next_state = A;  // stay in state A
            end
        end
        B: begin
            if (w) begin
                next_state = C;  // transition to state C
            end else begin
                next_state = D;  // transition to state D
            end
        end
        C: begin
            if (w) begin
                next_state = E;  // transition to state E
            end else begin
                next_state = D;  // transition to state D
            end
        end
        D: begin
            if (w) begin
                next_state = F;  // transition to state F
            end else begin
                next_state = A;  // transition to state A
            end
        end
        E: begin
            if (w) begin
                next_state = E;  // stay in state E
            end else begin
                next_state = D;  // transition to state D
            end
        end
        F: begin
            if (w) begin
                next_state = C;  // transition to state C
            end else begin
                next_state = D;  // transition to state D
            end
        end
        default: next_state = A;  // default to state A
    endcase
end

// Step 7: Implement the output logic
always @(*) begin
    // Step 8: Define the output z
    case (current_state)
        A: z = 0;  // output z = 0 when in state A
        B: z = 0;  // output z = 0 when in state B
        C: z = 0;  // output z = 0 when in state C
        D: z = 0;  // output z = 0 when in state D
        E: z = w;  // output z = w when in state E, Fix: output z should be equal to w when in state E
        F: z = w;  // output z = w when in state F, Fix: output z should be equal to w when in state F
        default: z = 0;
    endcase
end

// Additional comment: The state machine is designed to match the given state transitions and output logic.

endmodule