module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step2: Define state parameters
parameter IDLE = 2'b00, INVERT = 2'b01, ADD_ONE = 2'b10;

// Step3: Declare necessary registers
reg [1:0] current_state, next_state;
reg carry; // Used for adding one in 2's complement

// Step4: Implement state transition logic with reset handling
always @(posedge clk or posedge areset) begin
    if (areset)
        current_state <= IDLE; // Reset to IDLE state
    else
        current_state <= next_state; // Update state
end

// Step5: Implement next state logic based on current state and input
always @(*) begin
    case (current_state)
        IDLE: begin
            if (!areset) // Wait for reset to be released
                next_state = INVERT;
            else
                next_state = IDLE;
        end
        INVERT: begin
            next_state = ADD_ONE; // Move to ADD_ONE state
        end
        ADD_ONE: begin
            next_state = ADD_ONE; // Stay in ADD_ONE
        end
        default: next_state = IDLE; // Default case
    endcase
end

// Step6: Determine output logic based on the current state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        z <= 0; // Reset output
        carry <= 0; // Reset carry
    end else begin
        case (current_state)
            IDLE: begin
                z <= 0; // Output should be 0 in IDLE
                carry <= 0; // Reset carry
            end
            INVERT: begin
                z <= ~x; // Output inverted x
                carry <= 1; // Set carry for ADD_ONE
            end
            ADD_ONE: begin
                z <= x ^ carry; // Add carry to inverted bit
                carry <= x & carry; // Update carry
            end
        endcase
    end
end

endmodule