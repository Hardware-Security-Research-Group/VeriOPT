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
reg bit_flip; // Flag to indicate if bit flipping is needed

// Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset state to IDLE, output z to 0, and reset bit_flip
        state <= IDLE;
        z <= 0;
        bit_flip <= 0;
    end else begin
        // Fix: Update state with next_state
        state <= next_state;
    end
end

// State Transition Logic and Output Logic
always @(posedge clk) begin
    case (state)
        IDLE: begin
            if (x == 1) begin
                // Fix: Start flipping bits after the first '1'
                next_state <= FLIP;
                bit_flip <= 1;
                z <= 1; // Output '1' (inverted '0' with carry 1)
            end else begin
                next_state <= IDLE;
                bit_flip <= 0;
                z <= x;
            end
        end
        FLIP: begin
            if (bit_flip) begin
                // Fix: Flip bits and output inverted value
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
                bit_flip <= 1;
                next_state <= FLIP;
            end else begin
                next_state <= PASS;
            end
        end
    endcase
end

endmodule