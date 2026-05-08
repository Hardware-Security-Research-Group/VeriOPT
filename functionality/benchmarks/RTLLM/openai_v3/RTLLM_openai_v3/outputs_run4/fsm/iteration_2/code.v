module fsm(
    input wire CLK,    // Clock signal
    input wire RST,    // Reset signal
    input wire IN,     // Input signal
    output reg MATCH   // Output signal indicating match
);

// State encoding using local parameters
localparam IDLE        = 3'b000; // Initial state
localparam S1          = 3'b001; // Detected "1"
localparam S2          = 3'b010; // Detected "10"
localparam S3          = 3'b011; // Detected "100"
localparam S4          = 3'b100; // Detected "1001"
localparam MATCH_STATE = 3'b101; // Detected "10011"

// Register to hold the current state
reg [2:0] state;
reg [2:0] next_state;

// State register logic
always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        // If RST is active, set the state to IDLE
        state <= IDLE;
    end else begin
        // Otherwise, update the state to next_state
        state <= next_state;
    end
end

// Next state logic
always @(*) begin
    // Default next state is the current state
    next_state = state;
    case (state)
        IDLE: begin
            // Fix: Correct transition from IDLE to S1 on IN=1
            if (IN) next_state = S1;
        end
        S1: begin
            // Fix: Correct transition from S1 to S2 on IN=0
            if (!IN) next_state = S2;
        end
        S2: begin
            // Fix: Correct transition from S2 to S3 on IN=0
            if (!IN) next_state = S3;
        end
        S3: begin
            // Fix: Correct transition from S3 to S4 on IN=1
            if (IN) next_state = S4;
        end
        S4: begin
            // Fix: Correct transition from S4 to MATCH_STATE on IN=1
            if (IN) next_state = MATCH_STATE;
        end
        MATCH_STATE: begin
            // Fix: If IN is 1, consider it as a continuation and move to S1
            if (IN) next_state = S1;
            else next_state = IDLE; // Reset to IDLE if sequence breaks
        end
    endcase
end

// Output logic
always @(*) begin
    // Fix: Set MATCH to 1 if current state is MATCH_STATE
    if (state == MATCH_STATE) begin
        MATCH = 1;
    end else begin
        // Otherwise set MATCH to 0
        MATCH = 0;
    end
end

endmodule