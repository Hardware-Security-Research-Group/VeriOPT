module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 2: Define state parameters for FSM
localparam IDLE  = 2'b00;
localparam BYTE1 = 2'b01;
localparam BYTE2 = 2'b10;
localparam BYTE3 = 2'b11;

// Step 3: Register to hold the current state and next state
reg [1:0] state, next_state;

// Step 4: State transition logic (sequential logic)
always @(posedge clk) begin
    if (reset) begin
        // On reset, set the state to IDLE
        state <= IDLE;
    end else begin
        // Update the current state to the next state
        state <= next_state;
    end
end

// Step 5: Next state logic (combinational logic)
always @(*) begin
    // Default to staying in the current state
    next_state = state;
    // Default to done being 0 unless we specify otherwise
    done = 0;

    case (state)
        IDLE: begin
            if (in[3] == 1'b1) begin
                // Transition to BYTE1 if in[3] is 1
                next_state = BYTE1;
            end
        end

        BYTE1: begin
            // Transition to BYTE2 after receiving the first byte
            next_state = BYTE2;
        end

        BYTE2: begin
            // Transition to BYTE3 after receiving the second byte
            next_state = BYTE3;
        end

        BYTE3: begin
            // Signal done to indicate message received
            done = 1;
            // Transition back to IDLE for the next message detection
            next_state = IDLE;
        end
    endcase
end

endmodule