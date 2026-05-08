module fsm(
    input wire CLK,     // Clock signal
    input wire RST,     // Reset signal
    input wire IN,      // Input signal
    output reg MATCH    // Output signal indicating a match
);

    // State encoding
    parameter IDLE = 3'b000,
              S1 = 3'b001,
              S2 = 3'b010,
              S3 = 3'b011,
              S4 = 3'b100,
              MATCH_STATE = 3'b101;

    // Register to hold the current state
    reg [2:0] state;

    // State transition logic and output logic combined for Mealy FSM behavior
    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            // Step 6: Reset Logic
            // When RST is active, reset state to IDLE and MATCH to 0
            state <= IDLE;
            MATCH <= 0;
        end else begin
            // State transition and output logic
            case (state)
                IDLE: begin
                    if (IN) state <= S1;
                    MATCH <= 0; // Ensure MATCH is 0 when in IDLE
                end
                S1: begin
                    if (!IN) state <= S2;
                    MATCH <= 0; // Ensure MATCH is 0 when in S1
                end
                S2: begin
                    if (!IN) state <= S3;
                    MATCH <= 0; // Ensure MATCH is 0 when in S2
                end
                S3: begin
                    if (IN) state <= S4;
                    MATCH <= 0; // Ensure MATCH is 0 when in S3
                end
                S4: begin
                    if (IN) begin
                        state <= MATCH_STATE; // Transition to MATCH_STATE
                        MATCH <= 1;  // Fix: Assert MATCH when sequence "10011" is detected
                    end else begin
                        state <= IDLE;
                        MATCH <= 0; // Ensure MATCH is 0 when transitioning to IDLE
                    end
                end
                MATCH_STATE: begin
                    state <= (IN) ? S1 : S2; // Prepare for new sequence detection
                    MATCH <= 0; // Reset MATCH after detection
                end
                default: begin
                    state <= IDLE;
                    MATCH <= 0; // Default case to handle unexpected states
                end
            endcase
        end
    end

endmodule