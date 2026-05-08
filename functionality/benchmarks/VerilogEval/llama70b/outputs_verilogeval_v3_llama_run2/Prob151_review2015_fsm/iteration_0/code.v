// Step 1: Define the Module Interface
module TopModule (
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    output shift_ena,
    output counting,
    output done
);

// Step 2: Determine the Finite-State Machine (FSM) States
parameter IDLE = 4'd0, SHIFT = 4'd1, COUNTING = 4'd2, DONE = 4'd3, ACK = 4'd4;
reg [3:0] state;

// Step 3: Define the State Transitions
reg [3:0] pattern;
reg [3:0] shift_cnt;

// Step 4: Implement the Output Logic
// Implementing the output logic for shift_ena, counting, and done
assign shift_ena = (state == SHIFT && shift_cnt < 4); // Output logic for shift_ena
assign counting = (state == COUNTING); // Output logic for counting
assign done = (state == DONE); // Output logic for done

// Step 5: Implement the Reset Logic
// Implementing the reset logic for the state machine
always @(posedge clk or posedge reset) begin
    // Step 1: Reset the state machine
    if (reset) begin
        state <= IDLE; // Reset the state to IDLE
        pattern <= 4'd0; // Reset the pattern
        shift_cnt <= 4'd0; // Reset the shift count
    end else begin
        // Step 3: Define the state transitions
        case (state)
            IDLE: begin
                // Step 3: Check for the start pattern (1101)
                if (data == 1'b1) begin
                    pattern <= pattern << 1 | 1'b1; // Shift the pattern
                    if (pattern == 4'd13) begin
                        state <= SHIFT; // Transition to SHIFT state
                        pattern <= 4'd0; // Reset the pattern
                    end else begin
                        state <= IDLE; // Stay in IDLE state
                    end
                end else begin
                    pattern <= 4'd0; // Reset the pattern
                    state <= IDLE; // Stay in IDLE state
                end
            end
            SHIFT: begin
                // Step 3: Shift in 4 more bits
                shift_cnt <= shift_cnt + 1; // Increment the shift count
                if (shift_cnt == 4'd4) begin
                    state <= COUNTING; // Transition to COUNTING state
                    shift_cnt <= 4'd0; // Reset the shift count
                end else begin
                    state <= SHIFT; // Stay in SHIFT state
                end
            end
            COUNTING: begin
                // Step 3: Wait for the counters to finish counting
                if (done_counting) begin
                    state <= DONE; // Transition to DONE state
                end else begin
                    state <= COUNTING; // Stay in COUNTING state
                end
            end
            DONE: begin
                // Step 3: Notify the user and wait for acknowledgement
                if (ack) begin
                    state <= ACK; // Transition to ACK state
                end else begin
                    state <= DONE; // Stay in DONE state
                end
            end
            ACK: begin
                // Step 3: Wait for acknowledgement
                if (ack) begin
                    state <= IDLE; // Transition to IDLE state
                end else begin
                    state <= ACK; // Stay in ACK state
                end
            end
            default: state <= IDLE; // Default state is IDLE
        endcase
    end
end

endmodule