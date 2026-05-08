module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Parameter declaration
parameter NUM_BYTES = 3;

// Register declaration
reg [1:0] state; // 0: SEARCH, 1: RECEIVE, 2: DONE
reg [1:0] byte_count;
reg done_reg; // New register to hold the done signal
reg [1:0] prev_state; // New register to store the previous state

// step1: Initialize the state machine
initial begin
    state = 0; // SEARCH
    byte_count = 0;
    done_reg = 0; // Initialize done_reg to 0
    prev_state = 0; // Initialize prev_state to 0
end

// step2: Handle the reset condition
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // step2: Reset the state machine to the initial state
        state <= 0; // SEARCH
        byte_count <= 0;
        done_reg <= 0; // Reset done_reg to 0
        prev_state <= 0; // Reset prev_state to 0
    end else begin
        // step3: Search for the first byte of a message
        case (state)
            0: begin // SEARCH
                if (in[3] == 1) begin
                    // Transition to the "RECEIVE" state and set byte_count to 1
                    state <= 1; // RECEIVE
                    byte_count <= 1;
                end else begin
                    // Stay in the "SEARCH" state and do not increment byte_count
                    state <= 0; // SEARCH
                    byte_count <= 0;
                end
            end
            1: begin // RECEIVE
                if (byte_count < NUM_BYTES - 1) begin
                    // Increment byte_count and stay in the "RECEIVE" state
                    state <= 1; // RECEIVE
                    byte_count <= byte_count + 1;
                end else begin
                    // Transition to the "DONE" state
                    state <= 2; // DONE
                    byte_count <= 0;
                end
            end
            2: begin // DONE
                // Transition back to the "SEARCH" state
                state <= 0; // SEARCH
            end
        endcase
    end
end

// FIX: Update the prev_state register
always @(posedge clk) begin
    prev_state <= state; // Update prev_state to the current state
end

// FIX: Update the done_reg register
always @(posedge clk) begin
    if (state == 2) begin
        // FIX: Assert done_reg when state is DONE
        done_reg <= 1;
    end else if (state == 0 && prev_state == 2) begin
        // FIX: Deassert done_reg when state transitions from DONE to SEARCH
        done_reg <= 0;
    end else begin
        // FIX: Do not change done_reg if state is not DONE or transitioning from DONE to SEARCH
        done_reg <= done_reg;
    end
end

// FIX: Assign the done signal to the output
assign done = done_reg; // Assign done_reg to the output done

endmodule