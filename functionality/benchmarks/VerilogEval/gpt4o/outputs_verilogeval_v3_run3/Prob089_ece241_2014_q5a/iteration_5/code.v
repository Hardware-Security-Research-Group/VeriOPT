module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define states for the state machine
parameter IDLE = 1'b0, COMPLEMENT = 1'b1;

// Declare necessary registers
reg state, next_state;
reg [1:0] bit_state; // New: Track the state of bit processing
reg carry;  // Track the carry for 2's complement

// State Machine Initialization and Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On reset, initialize the state to IDLE and set registers
        state <= IDLE;
        bit_state <= 2'b00; // New: Reset bit processing state
        carry <= 1'b1;
        z <= 1'b0; // Ensure z is reset properly
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// State Transition Logic
always @(*) begin
    case (state)
        IDLE: begin
            // During IDLE, wait for reset to be deasserted to start complementing
            if (!areset) begin
                next_state = COMPLEMENT;
            end else begin
                next_state = IDLE;
            end
        end
        COMPLEMENT: begin
            // In COMPLEMENT, stay in the same state unless reset is asserted
            next_state = areset ? IDLE : COMPLEMENT;
        end
        default: next_state = IDLE;
    endcase
end

// Output Logic and 2's Complement Handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // During reset, output is 0
        z <= 1'b0;
    end else if (state == COMPLEMENT) begin
        // New: Handle each bit based on its processing state
        if (bit_state == 2'b00) begin
            // Initial bit handling
            if (x == 1'b1) begin
                bit_state <= 2'b01; // Move to inversion state
            end
            z <= x; // Output the bit as it is until inversion starts
        end else if (bit_state == 2'b01) begin
            // Perform bit inversion
            {carry, z} <= {1'b0, ~x} + carry;
            bit_state <= 2'b10; // Move to carry addition state
        end else if (bit_state == 2'b10) begin
            // Perform carry addition
            {carry, z} <= z + carry;
        end
    end else begin
        z <= 1'b0;
    end
end

endmodule