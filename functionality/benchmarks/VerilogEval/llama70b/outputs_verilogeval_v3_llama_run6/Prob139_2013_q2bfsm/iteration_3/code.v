module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 1: Define the states of the Finite State Machine (FSM)
parameter STATE_A = 2'd0;
parameter STATE_B = 2'd1;
parameter STATE_C = 2'd2;
parameter STATE_D = 2'd3;
parameter STATE_E = 2'd4;
parameter STATE_F = 2'd5;

// Step 2: Declare the state register
reg [1:0] state;
reg [1:0] x_counter; // Counter to detect the sequence 1, 0, 1
reg [1:0] y_counter; // Counter to detect the y signal

// Step 3: Implement the state transition logic
always @(posedge clk or negedge resetn) begin
    // Step 3a: Handle the reset condition
    if (!resetn) begin
        // Fix: Reset the state and counters
        state <= STATE_A;
        f <= 0;
        g <= 0;
        x_counter <= 0;
        y_counter <= 0;
    end else begin
        // Step 3b: Implement the state machine
        case (state)
            STATE_A: begin
                // Transition to STATE_B and set f to 1 for one clock cycle
                // Fix: Set f to 1 only for one clock cycle
                state <= STATE_B;
                f <= 1;
                g <= 0;
                x_counter <= 0;
                y_counter <= 0;
            end
            STATE_B: begin
                // Transition to STATE_C
                state <= STATE_C;
                // Fix: Set f to 0 after one clock cycle
                f <= 0;
                g <= 0;
                x_counter <= 0;
                y_counter <= 0;
            end
            STATE_C: begin
                // Detect the sequence 1, 0, 1
                // Fix: Correctly detect the sequence 1, 0, 1
                if (x) begin
                    if (x_counter == 0) begin
                        // Fix: Set x_counter to 1 if x is 1
                        x_counter <= 1;
                    end else if (x_counter == 2) begin
                        // Fix: Set x_counter to 3 if x is 1 after 0
                        x_counter <= 3;
                    end else begin
                        // Fix: Reset x_counter if x is not 1, 0, 1
                        x_counter <= 0;
                    end
                end else if (x_counter == 1) begin
                    // Fix: Set x_counter to 2 if x is 0 after 1
                    x_counter <= 2;
                end else begin
                    // Fix: Reset x_counter if x is not 1, 0, 1
                    x_counter <= 0;
                end
                // Fix: Transition to STATE_D if the sequence is detected
                if (x_counter == 3) begin
                    state <= STATE_D;
                    x_counter <= 0;
                end
            end
            STATE_D: begin
                // Detect the y signal
                // Fix: Correctly detect the y signal
                if (y) begin
                    // Fix: Transition to STATE_E if y is 1
                    state <= STATE_E;
                    y_counter <= 0;
                end else if (y_counter == 2) begin
                    // Fix: Transition to STATE_F if y is not 1 within two clock cycles
                    state <= STATE_F;
                    y_counter <= 0;
                end else begin
                    // Fix: Increment y_counter if y is not 1
                    y_counter <= y_counter + 1;
                end
            end
            STATE_E: begin
                // Fix: Handle reset condition in STATE_E
                if (!resetn) begin
                    state <= STATE_A;
                    g <= 0;
                end else begin
                    // Fix: Set g to 1 in STATE_E
                    g <= 1;
                end
            end
            STATE_F: begin
                // Fix: Handle reset condition in STATE_F
                if (!resetn) begin
                    state <= STATE_A;
                    g <= 0;
                end else begin
                    // Fix: Set g to 0 in STATE_F
                    g <= 0;
                end
            end
        endcase
    end
end

endmodule