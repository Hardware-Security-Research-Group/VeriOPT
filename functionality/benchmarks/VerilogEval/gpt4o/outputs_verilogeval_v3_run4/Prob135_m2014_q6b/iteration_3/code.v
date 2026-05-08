module TopModule (
    input [2:0] y,  // Input representing the initial state (reintroduced to align with the testbench)
    input w,        // Input signal to determine state transitions
    input clk,      // Clock signal for state update
    input rst_n,    // Asynchronous active-low reset
    output reg Y1   // Output representing y[1]
);

    // Declare state encoding using local parameters
    localparam A = 3'b000;
    localparam B = 3'b001;
    localparam C = 3'b010;
    localparam D = 3'b011;
    localparam E = 3'b100;
    localparam F = 3'b101;

    // Register to hold the current state
    reg [2:0] state;

    // Register to hold the next state
    reg [2:0] next_state;

    // Step 3: State Transition Logic
    always @(*) begin
        case (state)
            A: begin
                if (w == 0)
                    next_state = B;  // Transition from A to B
                else
                    next_state = A;  // Remain in A
            end
            B: begin
                if (w == 0)
                    next_state = C;  // Transition from B to C
                else
                    next_state = D;  // Transition from B to D
            end
            C: begin
                if (w == 0)
                    next_state = E;  // Transition from C to E
                else
                    next_state = D;  // Transition from C to D
            end
            D: begin
                if (w == 0)
                    next_state = F;  // Transition from D to F
                else
                    next_state = A;  // Transition from D to A
            end
            E: begin
                if (w == 0)
                    next_state = E;  // Remain in E
                else
                    next_state = D;  // Transition from E to D
            end
            F: begin
                if (w == 0)
                    next_state = C;  // Transition from F to C
                else
                    next_state = D;  // Transition from F to D
            end
            default: next_state = A;  // Default state
        endcase
    end

    // Step 4: State Update Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= y;  // Initialize state with input y on reset
        else
            state <= next_state;  // Update state to next state
    end

    // Step 5: Output Logic
    always @(*) begin
        Y1 = state[1];  // Y1 is the middle bit of the current state (y[1])
    end

endmodule