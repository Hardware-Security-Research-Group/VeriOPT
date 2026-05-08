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

// Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset state to IDLE, output z to 0, and reset flip_started
        state <= IDLE;
        z <= 0;
        flip_started <= 0;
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
                z <= 0; // Output initial '0' before flipping starts
            end else begin
                next_state <= IDLE;
                flip_started <= 0;
                z <= 0;
            end
        end
        FLIP: begin
            // Fix: If flip has started, complement x, else pass x
            if (flip_started) begin
                z <= ~x;
                next_state <= PASS;
            end else begin
                z <= x;
                next_state <= FLIP;
            end
        end
        PASS: begin
            // Fix: Pass the input x as it is after flipping
            z <= x;
            // Stay in PASS state or go back to FLIP based on input
            if (x == 1) begin
                flip_started <= 1;
                next_state <= FLIP;
            end else begin
                next_state <= PASS;
            end
        end
    endcase
end

endmodule