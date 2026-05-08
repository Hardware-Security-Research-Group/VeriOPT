module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// State Definitions
parameter STATE_A = 2'b00;
parameter STATE_B = 2'b01;
parameter STATE_C = 2'b10;
parameter STATE_D = 2'b11;

// Registers for current state and next state
reg [1:0] current_state, next_state;

// Counter and flags
reg [1:0] x_count;
reg y_check_counter;
reg x_sequence_detected;

// Sequential logic for state transition
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        // Reset logic - Step 4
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
            // Remain in STATE_A until reset is de-asserted
            if (resetn) begin
                next_state = STATE_B;
            end
        end
        
        STATE_B: begin
            // Set f to 1 for one clock cycle - Step 2
            f = 1;
            next_state = STATE_C;
        end

        STATE_C: begin
            // Detect x sequence 1, 0, 1 - Step 3
            if (x_sequence_detected) begin
                next_state = STATE_D;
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
            // Set g to 1 and check y within two cycles - Step 4
            g = 1;
            if (y_check_counter < 2) begin
                y_check_counter <= y_check_counter + 1;
                if (y == 1) begin
                    next_state = STATE_D;
                end else if (y_check_counter == 2) begin
                    next_state = STATE_E;
                end
            end else begin
                next_state = STATE_E;
            end
        end

        STATE_E: begin
            // Maintain g based on y check - Step 5
            if (y_check_counter < 2 && y == 1) begin
                g = 1;
            end else begin
                g = 0;
            end
        end
    endcase
end

endmodule