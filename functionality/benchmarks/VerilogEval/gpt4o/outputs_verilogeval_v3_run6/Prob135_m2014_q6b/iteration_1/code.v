module TopModule (
    input [2:0] y,  // Input y (3 bits) representing the current state
    input w,        // Input w for state transitions
    input clk,      // Clock input for synchronous operation
    input rst_n,    // Active low reset input
    output Y1       // Output Y1 which is the second bit of the state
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

    // Output assignment: Y1 is the second bit of the current state
    assign Y1 = state[1];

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

    // Sequential logic for state update and reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= A;  // Initialize to state A on reset
        end else begin
            state <= next_state;  // Update current state to next state
        end
    end

endmodule