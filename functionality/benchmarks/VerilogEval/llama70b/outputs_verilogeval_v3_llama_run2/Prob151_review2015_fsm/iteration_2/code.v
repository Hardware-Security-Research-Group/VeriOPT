// Step 1: Define the Module Interface
module TopModule (
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    output reg shift_ena, // Declare shift_ena as a reg type
    output reg counting, // Declare counting as a reg type
    output reg done // Declare done as a reg type
);

// Step 2: Determine the Finite-State Machine (FSM) States
parameter IDLE = 4'd0, SHIFT = 4'd1, COUNTING = 4'd2, DONE = 4'd3, ACK = 4'd4;
reg [3:0] state;

// Step 3: Define the State Transitions
reg [3:0] pattern;
reg [3:0] shift_cnt;

// Step 4: Implement the Output Logic
// Implementing the output logic for shift_ena, counting, and done
always @(*) begin // Use always @(*) to ensure continuous assignment
    // Fix 1: Ensure that shift_ena is set to 0 when not in SHIFT state
    if (state == SHIFT && shift_cnt < 4) begin
        shift_ena = 1'b1; // Set shift_ena to 1 when in SHIFT state and shift_cnt < 4
    end else begin
        shift_ena = 1'b0; // Set shift_ena to 0 otherwise
    end
    
    // Fix 2: Ensure that counting is set to 0 when not in COUNTING state
    if (state == COUNTING) begin
        counting = 1'b1; // Set counting to 1 when in COUNTING state
    end else begin
        counting = 1'b0; // Set counting to 0 otherwise
    end
    
    // Fix 3: Ensure that done is set to 0 when not in DONE state
    if (state == DONE) begin
        done = 1'b1; // Set done to 1 when in DONE state
    end else begin
        done = 1'b0; // Set done to 0 otherwise
    end
end

// Step 5: Implement the Reset Logic
// Implementing the reset logic for the state machine
always @(posedge clk or posedge reset) begin
    // Step 1: Reset the state machine
    if (reset) begin
        state <= IDLE; // Reset the state to IDLE
        pattern <= 4'd0; // Reset the pattern
        shift_cnt <= 4'd0; // Reset the shift count
        shift_ena <= 1'b0; // Reset shift_ena
        counting <= 1'b0; // Reset counting
        done <= 1'b0; // Reset done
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
                        shift_ena <= 1'b1; // Set shift_ena to 1 // Fix 4: Set shift_ena to 1 when transitioning to SHIFT state
                    end else begin
                        state <= IDLE; // Stay in IDLE state
                        shift_ena <= 1'b0; // Reset shift_ena
                    end
                end else begin
                    pattern <= 4'd0; // Reset the pattern
                    state <= IDLE; // Stay in IDLE state
                    shift_ena <= 1'b0; // Reset shift_ena
                end
            end
            SHIFT: begin
                // Step 3: Shift in 4 more bits
                shift_cnt <= shift_cnt + 1; // Increment the shift count
                if (shift_cnt == 4'd4) begin
                    state <= COUNTING; // Transition to COUNTING state
                    shift_cnt <= 4'd0; // Reset the shift count
                    shift_ena <= 1'b0; // Reset shift_ena // Fix 5: Reset shift_ena when transitioning to COUNTING state
                end else begin
                    state <= SHIFT; // Stay in SHIFT state
                end
            end
            COUNTING: begin
                // Step 3: Wait for the counters to finish counting
                if (done_counting) begin
                    state <= DONE; // Transition to DONE state
                    counting <= 1'b0; // Reset counting // Fix 6: Reset counting when transitioning to DONE state
                end else begin
                    state <= COUNTING; // Stay in COUNTING state
                end
            end
            DONE: begin
                // Step 3: Notify the user and wait for acknowledgement
                if (ack) begin
                    state <= IDLE; // Transition to IDLE state
                    done <= 1'b0; // Reset done // Fix 7: Reset done when transitioning to IDLE state
                end else begin
                    state <= DONE; // Stay in DONE state
                end
            end
            default: state <= IDLE; // Default state is IDLE
        endcase
    end
end

endmodule