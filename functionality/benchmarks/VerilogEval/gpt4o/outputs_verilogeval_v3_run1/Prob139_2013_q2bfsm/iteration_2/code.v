module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// State Definitions
parameter STATE_A = 3'b000; // Initial state
parameter STATE_B = 3'b001; // State after reset is de-asserted, f is set to 1
parameter STATE_C = 3'b010; // Monitoring x for sequence 1, 0, 1
parameter STATE_D = 3'b011; // g is set to 1, checking y within two clock cycles
parameter STATE_E = 3'b100; // Final state, g maintained based on y check

// Registers for current state and next state
reg [2:0] current_state, next_state;

// Counter and flags
reg [1:0] x_count;
reg [1:0] y_check_counter;
reg x_sequence_detected;

// Sequential logic for state transition
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        // Reset logic
        current_state <= STATE_A;
        f <= 0;
        g <= 0;
        x_count <= 0;
        y_check_counter <= 0;
        x_sequence_detected <= 0;
    end else begin
        current_state <= next_state;
    end
end

// Combinational logic for next state and outputs
always @(*) begin
    // Default values
    next_state = current_state;
    f = 0;
    g = 0;
    
    case (current_state)
        STATE_A: begin
            // Transition to STATE_B when resetn is de-asserted
            if (resetn) begin
                next_state = STATE_B;
            end
        end
        
        STATE_B: begin
            // Fix: Set f to 1 for one clock cycle
            f = 1;
            next_state = STATE_C;
        end

        STATE_C: begin
            // Fix: Detect x sequence 1, 0, 1
            if (x_sequence_detected) begin
                next_state = STATE_D;
                x_sequence_detected = 0;
            end else begin
                if (x_count == 2'b00 && x == 1) begin
                    x_count <= 2'b01;
                end else if (x_count == 2'b01 && x == 0) begin
                    x_count <= 2'b10;
                end else if (x_count == 2'b10 && x == 1) begin
                    x_sequence_detected <= 1;
                end else begin
                    x_count <= 2'b00;
                end
            end
        end

        STATE_D: begin
            // Fix: Set g to 1 and check y within two cycles
            g = 1;
            if (y_check_counter < 2) begin
                y_check_counter = y_check_counter + 1;
                if (y == 1) begin
                    g = 1;
                    next_state = STATE_E;
                end else if (y_check_counter == 2) begin
                    g = 0;
                    next_state = STATE_E;
                end
            end else begin
                next_state = STATE_E;
            end
        end

        STATE_E: begin
            // Fix: Maintain g based on y check
            if (y_check_counter < 2 && y == 1) begin
                g = 1;
            end else begin
                g = 0;
            end
        end
    endcase
end

endmodule