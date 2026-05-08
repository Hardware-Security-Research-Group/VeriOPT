module fsm (
    input wire CLK,    // Clock signal
    input wire RST,    // Reset signal
    input wire IN,     // Input signal
    output reg MATCH   // Output signal indicating a match
);

// Step 1: Define the FSM States
typedef enum reg [2:0] {
    IDLE = 3'b000,  // Initial state
    S1   = 3'b001,  // Detected '1'
    S2   = 3'b010,  // Detected '10'
    S3   = 3'b011,  // Detected '100'
    S4   = 3'b100,  // Detected '1001'
    MATCH_STATE = 3'b101 // Detected '10011'
} state_t;

// Step 2: Declare Registers
reg [2:0] current_state, next_state;

// Step 3: Implement the State Transition Logic
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        current_state <= IDLE; // Reset state to IDLE
    end else begin
        current_state <= next_state;
    end
end

// Step 4: Determine Next State Logic
always @(*) begin
    case (current_state)
        IDLE: begin
            if (IN) next_state = S1;
            else next_state = IDLE;
        end
        S1: begin
            if (!IN) next_state = S2;
            else next_state = S1;
        end
        S2: begin
            if (!IN) next_state = S3;
            else next_state = S1;
        end
        S3: begin
            if (IN) next_state = S4;
            else next_state = IDLE;
        end
        S4: begin
            if (IN) next_state = MATCH_STATE;
            else next_state = S2;
        end
        MATCH_STATE: begin
            // Fix: Correctly handle transitions to allow for sequence overlap
            if (IN) next_state = S1;
            else next_state = S3;
        end
        default: next_state = IDLE;
    endcase
end

// Step 5: Implement Output Logic
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        MATCH <= 1'b0; // Reset MATCH output
    end else begin
        // Fix: Adjust MATCH to ensure it is asserted exactly when the sequence is detected
        if (current_state == S4 && IN == 1) begin
            MATCH <= 1'b1; // Assert MATCH when sequence '10011' is detected
        end else begin
            MATCH <= 1'b0; // Deassert MATCH otherwise
        end
    end
end

endmodule