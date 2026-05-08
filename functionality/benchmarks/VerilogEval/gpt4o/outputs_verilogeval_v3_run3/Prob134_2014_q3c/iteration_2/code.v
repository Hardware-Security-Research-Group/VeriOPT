module TopModule (
    input clk,
    input rst, // Added reset signal for state initialization
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

// Step 2: State Encoding using local parameters
localparam STATE_000 = 3'b000;
localparam STATE_001 = 3'b001;
localparam STATE_010 = 3'b010;
localparam STATE_011 = 3'b011;
localparam STATE_100 = 3'b100;

// Step 3: Declare registers for current and next state
reg [2:0] current_state;
reg [2:0] next_state;

// Step 3: Sequential logic for state register update with reset
always @(posedge clk or posedge rst) begin
    if (rst) // Fix: Initialize current_state with input y on reset
        current_state <= y; // Use input y to initialize current_state
    else
        current_state <= next_state;
end

// Step 4: Combinational logic for next state determination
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

// Step 5: Output logic for z and Y0
always @(*) begin
    case (current_state)
        STATE_011, STATE_100: z = 1; // Fix: Ensure z reflects correct current state
        default: z = 0;
    endcase
end

// Step 5: Assign Y0 to the least significant bit of next state
always @(*) begin
    Y0 = next_state[0]; // Fix: Ensure Y0 is correctly assigned from next_state
end

endmodule