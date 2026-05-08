module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define state parameters for the Moore state machine
parameter IDLE = 2'b00, COMPLEMENT = 2'b01;

// Register Declarations
reg [1:0] state, next_state; // Current and next state registers
reg carry; // Carry bit for the 2's complement operation

// State Transition Logic
always @(posedge clk or negedge areset) begin
    if (!areset)
        state <= IDLE; // On reset, move to IDLE state
    else
        state <= next_state; // Otherwise, update state to next_state
end

// Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            if (!x) 
                next_state = COMPLEMENT; // If input x is low, start complementing
            else
                next_state = IDLE; // Stay in IDLE if x is high
        end

        COMPLEMENT: begin
            next_state = COMPLEMENT; // Stay in COMPLEMENT state
        end

        default: next_state = IDLE; // Default to IDLE state
    endcase
end

// Output Logic and Carry Calculation
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        z <= 0; // Reset output z
        carry <= 1; // Initialize carry to 1 for 2's complement
    end else begin
        case (state)
            COMPLEMENT: begin
                // Fix: Properly calculate 2's complement bit and manage carry
                z <= x ^ carry; // XOR input with carry to calculate complement
                if (x == 0)
                    carry <= carry; // Maintain carry if x is 0
                else
                    carry <= 0; // Reset carry if x is 1
            end
            default: z <= 0; // Output default to 0 in other states
        endcase
    end
end

endmodule