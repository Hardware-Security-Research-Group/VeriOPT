module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: State Definitions
parameter STATE_A = 3'b000;
parameter STATE_B = 3'b001;
parameter STATE_C = 3'b010;
parameter STATE_D = 3'b011;
parameter STATE_E = 3'b100;
parameter STATE_F = 3'b101;

// Step 3: Declare State Registers
reg [2:0] state;      // Current state
reg [2:0] next_state; // Next state

// Debugging: Track the current state changes
always @(posedge clk) begin
    $display("Time: %0d, State: %b, Input w: %b, Output z: %b", $time, state, w, z);
end

// Step 3: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= STATE_A; // Reset to STATE_A
    end
    else begin
        state <= next_state; // Update state to next state
    end
end

// Step 4: Next State Logic
always @(*) begin
    case (state)
        STATE_A: begin
            if (w == 0)
                next_state = STATE_B;
            else
                next_state = STATE_A;
        end
        STATE_B: begin
            if (w == 0)
                next_state = STATE_C;
            else
                next_state = STATE_D;
        end
        STATE_C: begin
            if (w == 0)
                next_state = STATE_E;
            else
                next_state = STATE_D;
        end
        STATE_D: begin
            if (w == 0)
                next_state = STATE_F;
            else
                next_state = STATE_A;
        end
        STATE_E: begin
            if (w == 0)
                next_state = STATE_E;
            else
                next_state = STATE_D;
        end
        STATE_F: begin
            if (w == 0)
                next_state = STATE_C;
            else
                next_state = STATE_D;
        end
        default: next_state = STATE_A; // Default state
    endcase
end

// Step 5: Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        z <= 0; // Reset output to 0
    end
    else begin
        // Fix: Ensure output logic is correctly set based on the current state
        case (state)
            STATE_E, STATE_F: z <= 1; // Output 1 for states E and F
            default: z <= 0; // Output 0 for all other states
        endcase
    end
end

endmodule