module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define states for the state machine
parameter IDLE = 2'b00;
parameter FLIP = 2'b01;
parameter PASS = 2'b10;

// Registers to hold the current and next state
reg [1:0] state, next_state;
reg flip_started; // Flag to indicate if flipping has started
reg carry; // Carry bit for 2's complement

// Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset state to IDLE, output z to 0, reset flip_started, and carry
        state <= IDLE;
        z <= 0;
        flip_started <= 0;
        carry <= 0;
    end else begin
        // Fix: Update state with next_state
        state <= next_state;
    end
end

// State Transition Logic and Output Logic
always @(posedge clk) begin
    case (state)
        IDLE: begin
            // Fix: Start flip when first '1' is encountered
            if (x == 1) begin
                next_state <= FLIP;
                flip_started <= 1;
                carry <= 1; // Fix: Set carry to 1 for 2's complement
                z <= 0; // Output initial '0' before flipping starts
            end else begin
                next_state <= IDLE;
                flip_started <= 0;
                z <= 0;
            end
        end
        FLIP: begin
            if (flip_started) begin
                // Fix: Complement x and add carry
                z <= ~x + carry;
                carry <= 0; // Fix: Clear carry after use
                next_state <= PASS;
            end else begin
                z <= x; // Pass x if flip hasn't started
                next_state <= FLIP;
            end
        end
        PASS: begin
            // Fix: Pass the input x as it is after flipping
            z <= x;
            // Stay in PASS state or go back to FLIP based on input
            if (x == 1) begin
                flip_started <= 1;
                carry <= 1; // Fix: Reset carry for new sequence
                next_state <= FLIP;
            end else begin
                next_state <= PASS;
            end
        end
    endcase
end

endmodule