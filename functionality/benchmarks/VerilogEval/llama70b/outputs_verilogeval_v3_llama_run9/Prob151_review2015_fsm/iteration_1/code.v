module TopModule(
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output shift_ena,
    output counting,
    output done
);

// Step 1: Define the Finite State Machine (FSM) States
parameter IDLE = 4'd0; // idle state
parameter SHIFT = 4'd1; // shift state
parameter COUNTING = 4'd2; // counting state
parameter DONE_WAIT = 4'd3; // done wait state
reg [3:0] state; // state register
reg [3:0] next_state; // next state register

// Step 2: Detect the Start Pattern (1101)
// Create a shift register to store incoming data bits
reg [3:0] shift_reg; // shift register
always @(posedge clk) begin
    // Step 2: Detect the Start Pattern (1101)
    if (reset) begin
        // Reset the shift register
        shift_reg <= 4'd0; // reset shift register
    end else begin
        // Shift in incoming data bits
        shift_reg <= {shift_reg[2:0], data}; // shift in incoming data bits
    end
end

// Step 3: Shift in 4 More Bits
// Create a counter to shift in 4 more bits
reg [1:0] shift_count; // shift count
always @(posedge clk) begin
    // Step 3: Shift in 4 More Bits
    if (reset) begin
        // Reset the shift count
        shift_count <= 2'd0; // reset shift count
    end else if (state == SHIFT) begin
        // Increment the shift count
        if (shift_count == 2'd3) begin
            // Reset the shift count
            shift_count <= 2'd0; // reset shift count
        end else begin
            // Increment the shift count
            shift_count <= shift_count + 1; // increment shift count
        end
    end
end

// Step 4: Wait for Counters to Finish Counting
// Create a register to store the duration
reg [3:0] duration; // duration register
always @(posedge clk) begin
    // Step 4: Wait for Counters to Finish Counting
    if (reset) begin
        // Reset the duration register
        duration <= 4'd0; // reset duration
    end else if (state == SHIFT && shift_count == 2'd3) begin
        // Store the duration
        duration <= shift_reg; // store duration
    end
end

// Step 5: Notify User and Wait for Acknowledgement
always @(posedge clk) begin
    // Step 5: Notify User and Wait for Acknowledgement
    if (reset) begin
        // Reset the state machine
        state <= IDLE; // reset state to IDLE
    end else begin
        // Update the state
        state <= next_state; // update state
    end
end

// Step 6: Handle Reset
always @(*) begin
    // Step 6: Handle Reset
    if (reset) begin
        // Reset the next state
        next_state <= IDLE; // reset next state to IDLE
    end else begin
        // Determine the next state
        case (state)
            IDLE: begin
                // Check for start pattern
                if (shift_reg == 4'd13) begin
                    // Transition to shift state
                    next_state <= SHIFT; // transition to SHIFT state
                end else begin
                    // Stay in idle state
                    next_state <= IDLE; // stay in IDLE state
                end
            end
            SHIFT: begin
                // Check for shift count
                if (shift_count == 2'd3) begin
                    // Transition to counting state
                    next_state <= COUNTING; // transition to COUNTING state
                end else begin
                    // Stay in shift state
                    next_state <= SHIFT; // stay in SHIFT state
                end
            end
            COUNTING: begin
                // Check for done counting
                if (done_counting) begin
                    // Transition to done wait state
                    next_state <= DONE_WAIT; // transition to DONE_WAIT state
                end else begin
                    // Stay in counting state
                    next_state <= COUNTING; // stay in COUNTING state
                end
            end
            DONE_WAIT: begin
                // Check for acknowledgement
                if (ack) begin
                    // Transition to idle state
                    next_state <= IDLE; // transition to IDLE state
                end else begin
                    // Stay in done wait state
                    next_state <= DONE_WAIT; // stay in DONE_WAIT state
                end
            end
        endcase
    end
end

// Step 7: Implement the State Transitions
// Implemented in the case statement above

// Step 8: Assign Outputs
// Assign output signals based on the current state
// Fix: Modify the shift_ena logic to ensure that it is asserted correctly
// Fix: Modify the counting logic to ensure that it is asserted correctly
// Fix: Modify the done logic to ensure that it is asserted correctly
always @(posedge clk) begin
    // Fix: Assign shift_ena signal based on the current state and shift count
    if (state == SHIFT && shift_count < 4) begin
        shift_ena <= 1'b1; // assert shift_ena signal
    end else begin
        shift_ena <= 1'b0; // deassert shift_ena signal
    end
    // Fix: Assign counting signal based on the current state and done_counting signal
    if (state == COUNTING && done_counting == 1'b0) begin
        counting <= 1'b1; // assert counting signal
    end else begin
        counting <= 1'b0; // deassert counting signal
    end
    // Fix: Assign done signal based on the current state and ack signal
    if (state == DONE_WAIT && ack == 1'b0) begin
        done <= 1'b1; // assert done signal
    end else begin
        done <= 1'b0; // deassert done signal
    end
end

endmodule