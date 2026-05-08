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

// step1: Initialize the state machine
initial begin
    state = 0; // SEARCH
    byte_count = 0;
end

// step2: Handle the reset condition
always @(posedge clk) begin
    if (reset) begin
        // step2: Reset the state machine to the initial state
        state <= 0; // SEARCH
        byte_count <= 0;
        done <= 0;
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
                    // Transition to the "DONE" state and set done to 1
                    state <= 2; // DONE
                    byte_count <= 0;
                    done <= 1;
                end
            end
            2: begin // DONE
                // Set done to 0 and transition back to the "SEARCH" state
                state <= 0; // SEARCH
                done <= 0;
            end
        endcase
    end
end

endmodule