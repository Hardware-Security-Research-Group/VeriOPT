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
reg [1:0] bit_state; // New state to track bit processing

// Step4: Implement state transition logic with reset handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        current_state <= IDLE; // Fix: Reset to IDLE state
        carry <= 0; // Fix: Reset carry
        z <= 0; // Fix: Reset output
    end else begin
        current_state <= next_state; // Update state
        // Fix: Update bit state and carry only during INVERT and ADD_ONE states
        if (current_state == INVERT) begin
            carry <= 1; // Prepare carry for ADD_ONE
        end else if (current_state == ADD_ONE) begin
            carry <= x & carry; // Update carry
        end
    end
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
    end else begin
        case (current_state)
            IDLE: begin
                z <= 0; // Output should be 0 in IDLE
            end
            INVERT: begin
                z <= ~x; // Output inverted x
            end
            ADD_ONE: begin
                z <= x ^ carry; // Add carry to inverted bit
            end
        endcase
    end
end

endmodule