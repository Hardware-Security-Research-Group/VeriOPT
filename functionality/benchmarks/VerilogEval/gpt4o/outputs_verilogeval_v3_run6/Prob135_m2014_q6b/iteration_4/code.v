module TopModule (
    input clk,      // Clock signal for synchronous state transitions
    input rst_n,    // Active low reset signal
    input w,        // Input w for state transitions
    output reg Y1   // Output Y1 which is the second bit of the state
);

    // Parameters for state encoding
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    reg [2:0] state;      // Register to hold the current state
    reg [2:0] next_state; // Register to hold the next state

    // Sequential logic to update state on the clock edge
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= A;  // Initialize to state A on reset
        else
            state <= next_state;  // Update to next state
    end

    // Combinational logic for next-state logic based on current state and input w
    always @(*) begin
        case (state)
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
            default: next_state = A;  // Default to state A for safety
        endcase
    end

    // Output logic: Y1 is the second bit of the current state
    always @(*) begin
        Y1 = state[1];
    end

endmodule