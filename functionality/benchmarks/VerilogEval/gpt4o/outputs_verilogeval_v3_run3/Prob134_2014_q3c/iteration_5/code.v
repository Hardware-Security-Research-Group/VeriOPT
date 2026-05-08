module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

// State Encoding using local parameters
localparam STATE_000 = 3'b000;
localparam STATE_001 = 3'b001;
localparam STATE_010 = 3'b010;
localparam STATE_011 = 3'b011;
localparam STATE_100 = 3'b100;

// Declare registers for current and next state
reg [2:0] current_state;
reg [2:0] next_state;

// Sequential logic for state register update with initialization using 'y'
always @(posedge clk) begin
    if (current_state === 3'bx) // Fix: Initialize current_state with input y
        current_state <= y; // Use input y to initialize current_state
    else
        current_state <= next_state;
end

// Combinational logic for next state determination
always @(*) begin
    case (current_state)
        STATE_000: begin
            if (x == 0)
                next_state = STATE_000;
            else
                next_state = STATE_001;
        end
        STATE_001: begin
            if (x == 0)
                next_state = STATE_001;
            else
                next_state = STATE_100;
        end
        STATE_010: begin
            if (x == 0)
                next_state = STATE_010;
            else
                next_state = STATE_001;
        end
        STATE_011: begin
            if (x == 0)
                next_state = STATE_001;
            else
                next_state = STATE_010;
        end
        STATE_100: begin
            if (x == 0)
                next_state = STATE_011;
            else
                next_state = STATE_100;
        end
        default: next_state = STATE_000; // Default case for safety
    endcase
end

// Output logic for z and Y0
always @(*) begin
    case (current_state)
        STATE_011, STATE_100: z = 1; // Correct assignment for z
        default: z = 0;
    endcase
end

// Assign Y0 to the least significant bit of next state
always @(*) begin
    Y0 = next_state[0]; // Correctly assign Y0 from next_state
end

endmodule