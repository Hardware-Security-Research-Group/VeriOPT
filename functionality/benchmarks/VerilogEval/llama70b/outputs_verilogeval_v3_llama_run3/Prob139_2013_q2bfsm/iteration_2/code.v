// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 2: Define the Finite State Machine (FSM) States
parameter STATE_A = 3'b000; // Initial state when reset is asserted
parameter STATE_B = 3'b001; // State after reset is de-asserted, f is set to 1
parameter STATE_C = 3'b010; // State where FSM monitors x for sequence 1, 0, 1
parameter STATE_D = 3'b011; // State where g is set to 1 and FSM monitors y
parameter STATE_E = 3'b100; // State where g remains 1 permanently
parameter STATE_F = 3'b101; // State where g is set to 0 permanently

// Step 2: Define the state register
reg [2:0] state;

// Step 3: Implement the State Transition Logic
always @(posedge clk or negedge resetn) begin
    // Step 3: Reset logic
    if (~resetn) begin
        // Reset the state to STATE_A
        state <= STATE_A;
        f <= 0;
        g <= 0;
    end else begin
        // Step 3: State transition logic
        case (state)
            STATE_A: begin
                // Transition to STATE_B when resetn is de-asserted
                if (!resetn) begin
                    // Fix 1: Corrected the condition for transitioning to STATE_B
                    state <= STATE_B;
                    f <= 1;
                    g <= 0;
                end else if (resetn) begin
                    // Fix 2: Added a condition to transition to STATE_B when resetn is asserted
                    state <= STATE_B;
                    f <= 1;
                    g <= 0;
                end else begin
                    state <= STATE_A;
                    f <= 0;
                    g <= 0;
                end
            end
            STATE_B: begin
                // Set f to 1 for one clock cycle and then transition to STATE_C
                state <= STATE_C;
                f <= 0;
                g <= 0;
            end
            STATE_C: begin
                // Monitor x for sequence 1, 0, 1
                static reg [2:0] x_seq = 3'b000;
                x_seq <= {x_seq[1:0], x};
                if (x_seq == 3'b101) begin
                    state <= STATE_D;
                    f <= 0;
                    g <= 1;
                end else begin
                    state <= STATE_C;
                    f <= 0;
                    g <= 0;
                end
            end
            STATE_D: begin
                // Monitor y for two clock cycles
                static reg [1:0] y_count = 2'b00;
                y_count <= y_count + 1;
                if (y) begin
                    // Fix 3: Corrected the condition for transitioning to STATE_E
                    state <= STATE_E;
                    f <= 0;
                    g <= 1;
                end else if (y_count == 2) begin
                    // Fix 4: Corrected the condition for transitioning to STATE_F
                    state <= STATE_F;
                    f <= 0;
                    g <= 0;
                end else begin
                    state <= STATE_D;
                    f <= 0;
                    g <= 1;
                end
            end
            STATE_E: begin
                // g remains 1 permanently
                state <= STATE_E;
                f <= 0;
                g <= 1;
            end
            STATE_F: begin
                // g is set to 0 permanently
                state <= STATE_F;
                f <= 0;
                g <= 0;
            end
            default: begin
                state <= STATE_A;
                f <= 0;
                g <= 0;
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
// The output logic is already implemented in the state transition logic

// Step 5: Implement the Reset Logic
// The reset logic is already implemented in the state transition logic

// Step 6: Combine the Logic into a Single Module
// The logic is already combined into a single module named TopModule

endmodule