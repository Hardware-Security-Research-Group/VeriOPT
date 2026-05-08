module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

// Define parameters for each state
parameter STATE_000 = 3'b000;
parameter STATE_001 = 3'b001;
parameter STATE_010 = 3'b010;
parameter STATE_011 = 3'b011;
parameter STATE_100 = 3'b100;

// Declare registers for current and next state
reg [2:0] current_state = STATE_000;  // Fix: Initialize to a valid state
reg [2:0] next_state;

// Always block for state transition logic
always @(posedge clk) begin
    // Update the current state to the next state at every positive edge of the clock
    current_state <= next_state;
end

// Combinational logic for next state determination
always @(*) begin
    case (current_state)
        STATE_000: begin
            if (x == 1'b0)
                next_state = STATE_000; // Correct transition for x = 0
            else
                next_state = STATE_001; // Correct transition for x = 1
        end
        STATE_001: begin
            if (x == 1'b0)
                next_state = STATE_001; // Correct transition for x = 0
            else
                next_state = STATE_100; // Correct transition for x = 1
        end
        STATE_010: begin
            if (x == 1'b0)
                next_state = STATE_010; // Correct transition for x = 0
            else
                next_state = STATE_001; // Correct transition for x = 1
        end
        STATE_011: begin
            if (x == 1'b0)
                next_state = STATE_001; // Correct transition for x = 0
            else
                next_state = STATE_010; // Correct transition for x = 1
        end
        STATE_100: begin
            if (x == 1'b0)
                next_state = STATE_011; // Correct transition for x = 0
            else
                next_state = STATE_100; // Correct transition for x = 1
        end
        default: next_state = STATE_000; // Default state
    endcase
end

// Combinational logic for output determination
always @(*) begin
    case (current_state)
        STATE_011: z = 1'b1; // z is 1 for state 011
        STATE_100: z = 1'b1; // z is 1 for state 100
        default: z = 1'b0; // z is 0 for other states
    endcase
end

// Assign Y0 to the least significant bit of the next state
always @(*) begin
    Y0 = next_state[0]; // Assign Y0 to LSB of next_state
end

endmodule