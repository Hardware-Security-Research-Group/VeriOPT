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
reg invert_phase; // Track if inversion phase is ongoing

// Step4: Implement state transition logic with reset handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        current_state <= IDLE; // Reset to IDLE state
        carry <= 0; // Reset carry
        z <= 0; // Reset output
        invert_phase <= 1; // Start with inversion phase
    end else begin
        current_state <= next_state; // Update state
    end
end

// Step5: Implement next state logic based on current state and input
always @(*) begin
    case (current_state)
        IDLE: begin
            if (!areset) begin
                next_state = INVERT; // Move to INVERT state after reset release
                invert_phase = 1; // Ensure inversion phase starts
            end else begin
                next_state = IDLE;
            end
        end
        INVERT: begin
            if (invert_phase) begin
                next_state = INVERT; // Stay in INVERT to process each bit
                invert_phase = 0; // Set to move to ADD_ONE next cycle
            end else begin
                next_state = ADD_ONE; // Move to ADD_ONE after inversion
            end
        end
        ADD_ONE: begin
            next_state = ADD_ONE; // Remain in ADD_ONE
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
                carry <= 1; // Prepare carry for ADD_ONE
            end
            ADD_ONE: begin
                z <= x ^ carry; // Add carry to inverted bit
                carry <= x & carry; // Update carry
            end
        endcase
    end
end

endmodule