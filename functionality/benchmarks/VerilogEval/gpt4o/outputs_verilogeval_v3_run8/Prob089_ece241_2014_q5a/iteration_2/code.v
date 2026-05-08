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

// Step 2: Declare state register and a flag for first '1' detection
reg [1:0] state, next_state;
reg first_one_detected; // Flag to detect the first '1'

// Step 3: State transition logic and asynchronous reset handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On reset, go to IDLE state and reset the first_one_detected flag
        state <= IDLE;
        first_one_detected <= 0;
    end else begin
        // Transition to the next state
        state <= next_state;

        // Capture the first '1' detection
        if (state == COPY && x == 1 && !first_one_detected) begin
            first_one_detected <= 1;
        end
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
            // Copy input x to output until the first '1' is encountered
            if (x == 1 && !first_one_detected) begin
                // Transition to COMPLEMENT state after detecting the first '1'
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