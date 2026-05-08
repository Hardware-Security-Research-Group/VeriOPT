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
            if (x) 
                next_state = COMPLEMENT; // If input x is high, start complementing
            else
                next_state = IDLE; // Stay in IDLE if x is low
        end

        COMPLEMENT: begin
            if (!x && carry)
                next_state = IDLE; // Go back to IDLE after processing a complete cycle
            else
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
                if (x) begin
                    // Fix: Properly calculate 2's complement bit and set carry
                    z <= ~x + carry; 
                    carry <= 0; // Set carry to 0 for subsequent bits after the first '1'
                end else begin
                    z <= ~x + carry; // For subsequent zeros
                end
            end
            default: z <= 0; // Output default to 0 in other states
        endcase
    end
end

endmodule