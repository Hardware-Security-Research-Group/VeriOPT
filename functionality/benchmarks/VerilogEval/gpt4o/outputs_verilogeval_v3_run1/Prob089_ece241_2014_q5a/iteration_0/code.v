module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2a: Define states for the state machine
parameter IDLE = 2'b00;
parameter FLIP = 2'b01;
parameter PASS = 2'b10;

// Step 2b: Registers to hold the current and next state
reg [1:0] state, next_state;

// Step 3: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    // Step 3b: On reset, set the state to IDLE and output z to 0
    if (areset) begin
        state <= IDLE;
        z <= 0;
    end else begin
        state <= next_state;
    end
end

// Step 4: State Transition Logic
always @(*) begin
    case (state)
        IDLE: begin
            // Step 4b: Move to FLIP when reset is released
            next_state = areset ? IDLE : FLIP;
        end
        FLIP: begin
            // Step 4c: Move to PASS and toggle z if x is high
            next_state = PASS;
        end
        PASS: begin
            // Step 4d: Move back to FLIP for more bits
            next_state = FLIP;
        end
    endcase
end

// Step 5: Output Logic
always @(*) begin
    case (state)
        FLIP: begin
            // Step 5b: Complement the input x in FLIP state
            z = ~x;
        end
        PASS: begin
            // Step 5c: Output remains unchanged in PASS state
            z = z;
        end
        default: begin
            z = 0; // Default output
        end
    endcase
end

endmodule