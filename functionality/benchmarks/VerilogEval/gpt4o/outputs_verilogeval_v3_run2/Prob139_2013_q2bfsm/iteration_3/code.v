module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Parameter for state encoding
parameter STATE_A = 3'b000;
parameter STATE_B = 3'b001;
parameter STATE_C = 3'b010;
parameter STATE_D = 3'b011;
parameter STATE_E = 3'b100;
parameter STATE_F = 3'b101;

// Registers for state and counters
reg [2:0] current_state, next_state;
reg [1:0] x_count;
reg [1:0] y_count;
reg x_detected; // Register to track x sequence
reg [1:0] f_counter; // Counter to ensure f is set for one cycle

// Sequential logic for state transitions
always @(posedge clk) begin
    if (!resetn) begin
        // On reset, go to STATE_A
        current_state <= STATE_A;
    end else begin
        // Otherwise, transition to the next state
        current_state <= next_state;
    end
end

// Next state logic
always @(*) begin
    // Default next state is the current state
    next_state = current_state;
    case (current_state)
        STATE_A: begin
            // Transition from STATE_A to STATE_B if reset is de-asserted
            if (resetn)
                next_state = STATE_B;
        end
        STATE_B: begin
            // Ensure f is set during STATE_B and then transition to STATE_C
            if (f_counter == 2'b01) // Ensure f is set for one cycle
                next_state = STATE_C;
        end
        STATE_C: begin
            // Monitor x for the sequence 1, 0, 1 and transition to STATE_D
            if (x_detected)
                next_state = STATE_D;
        end
        STATE_D: begin
            // Set g to 1 and monitor y for two cycles
            if (y == 1'b1)
                next_state = STATE_F;
            else if (y_count == 2'b01) // Ensure two clock cycles are checked
                next_state = STATE_E;
        end
        STATE_E: begin
            // Set g permanently to 0
            next_state = STATE_E;
        end
        STATE_F: begin
            // Maintain g as 1 permanently
            next_state = STATE_F;
        end
    endcase
end

// Output logic
always @(posedge clk) begin
    case (current_state)
        STATE_A: begin
            // Clear outputs on reset
            f <= 1'b0;
            g <= 1'b0;
            f_counter <= 2'b00; // Reset f_counter
        end
        STATE_B: begin
            // Set f to 1 in STATE_B for one cycle
            f <= 1'b1;
            f_counter <= f_counter + 1'b1; // Increment f_counter
        end
        STATE_C, STATE_D, STATE_E, STATE_F: begin
            // Reset f after STATE_B and manage g
            f <= 1'b0;
            g <= (current_state == STATE_D || current_state == STATE_F);
        end
    endcase
end

// Counter logic for x sequence
always @(posedge clk) begin
    if (!resetn) begin
        x_count <= 2'b00;
        x_detected <= 1'b0; // Reset x_detected
    end else if (current_state == STATE_C) begin
        // Track the sequence 1, 0, 1
        if (x_count == 2'b10 && x == 1'b1) begin
            x_detected <= 1'b1;
        end else begin
            x_count <= {x_count[0], x};
            x_detected <= 1'b0;
        end
    end
end

// Counter logic for y monitoring
always @(posedge clk) begin
    if (!resetn || current_state != STATE_D) begin
        y_count <= 2'b00;
    end else if (current_state == STATE_D) begin
        // Increment y_count each cycle in STATE_D
        y_count <= y_count + 1'b1;
    end
end

endmodule