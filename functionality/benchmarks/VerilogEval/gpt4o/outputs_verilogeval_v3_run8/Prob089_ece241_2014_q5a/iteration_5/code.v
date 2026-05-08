module TopModule (
    input wire clk,
    input wire areset,
    input wire x,
    output reg z
);

// Step 1: Define state parameters
parameter IDLE = 2'b00;
parameter COPY = 2'b01;
parameter COMPLEMENT = 2'b10;

// Step 2: Declare state register
reg [1:0] state, next_state;

// Step 3: State transition logic and asynchronous reset handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On reset, go to IDLE state
        state <= IDLE;
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// Step 4: Next state logic based on current state and input x
always @(*) begin
    case (state)
        IDLE: begin
            // Wait for reset to be de-asserted, then move to COPY state
            next_state = COPY;
        end
        COPY: begin
            // Transition to COMPLEMENT state after detecting the first '1'
            if (x == 1) begin
                next_state = COMPLEMENT;
            end else begin
                next_state = COPY;
            end
        end
        COMPLEMENT: begin
            // Stay in COMPLEMENT state, complementing subsequent bits
            next_state = COMPLEMENT;
        end
        default: begin
            // Default case to handle unexpected states, go to IDLE
            next_state = IDLE;
        end
    endcase
end

// Step 5: Output logic based on the current state
always @(*) begin
    case (state)
        COPY: begin
            // Output the same value as input x
            z = x;
        end
        COMPLEMENT: begin
            // Output the complement of input x
            z = ~x;
        end
        default: begin
            // Default output value
            z = 0;
        end
    endcase
end

endmodule