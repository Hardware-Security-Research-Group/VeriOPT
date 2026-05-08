module TopModule(
    input wire clk,
    input wire reset,
    input wire [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

    // Step 2: State Encoding
    parameter ABOVE_S2 = 2'b00;
    parameter BETWEEN_S2_S1 = 2'b01;
    parameter BETWEEN_S1_S0 = 2'b10;
    parameter BELOW_S0 = 2'b11;

    // Step 3: Declare State Registers
    reg [1:0] current_state;  // Register to hold the current state
    reg [1:0] previous_state; // Register to hold the previous state

    // Step 4: State Transition Logic
    always @(posedge clk) begin // Ensure synchronous reset
        if (reset) begin
            // Step 6: Reset Logic
            // If reset is active, set the initial state to BELOW_S0
            current_state <= BELOW_S0;
            previous_state <= BELOW_S0;
        end else begin
            // Save the current state to previous state before updating
            previous_state <= current_state;

            // Update current state based on sensor inputs
            case (s)
                3'b111: current_state <= ABOVE_S2;
                3'b011: current_state <= BETWEEN_S2_S1;
                3'b001: current_state <= BETWEEN_S1_S0;
                3'b000: current_state <= BELOW_S0;
                default: current_state <= BELOW_S0; // Fallback safety
            endcase
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        // Default values for outputs
        fr2 = 0;
        fr1 = 0;
        fr0 = 0;
        dfr = 0;

        case (current_state)
            ABOVE_S2: begin
                // No flow when above sensor s[2]
                fr2 = 0;
                fr1 = 0;
                fr0 = 0;
                dfr = 0;
            end
            BETWEEN_S2_S1: begin
                // Nominal flow rate fr0
                fr0 = 1;
                // Fix: Correct supplemental flow logic for dfr
                dfr = (previous_state == BELOW_S0 || previous_state == BETWEEN_S1_S0);
            end
            BETWEEN_S1_S0: begin
                // Nominal flow rate fr0 and fr1
                fr0 = 1;
                fr1 = 1;
                // Fix: Correct supplemental flow logic for dfr
                dfr = (previous_state == BELOW_S0 || previous_state == BETWEEN_S2_S1);
            end
            BELOW_S0: begin
                // Maximum flow rate fr0, fr1, and fr2
                fr0 = 1;
                fr1 = 1;
                fr2 = 1;
                dfr = 1;
            end
        endcase
    end

endmodule