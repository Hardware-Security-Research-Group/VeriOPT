// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 2: Determine the States of the Finite-State Machine
parameter IDLE = 4'd0;
parameter SHIFT = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE = 4'd3;

reg [3:0] state;
reg [3:0] next_state;

// Step 3: Implement the State Transition Logic
// Fix 1: Use a shift register to keep track of the previous values of the data signal
reg [3:0] data_shift;
reg [2:0] shift_counter; // Fix 2: Use a counter to keep track of the number of clock cycles spent in the SHIFT state
always @(posedge clk) begin
    if (reset) begin
        data_shift <= 4'd0;
        shift_counter <= 3'd0;
    end else begin
        // Shift in the data signal
        data_shift <= {data, data_shift[3:1]};
        if (state == SHIFT) begin
            // Increment the counter for each clock cycle in the SHIFT state
            shift_counter <= shift_counter + 1'd1;
        end else begin
            shift_counter <= 3'd0; // Reset the counter when not in the SHIFT state
        end
    end
end

always @(posedge clk or posedge reset) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        state <= IDLE; // Reset to IDLE state
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            IDLE: begin
                // Check for start sequence (1101)
                // Fix 3: Check the data_shift register instead of using the $past function
                if (data_shift == 4'd13) begin
                    next_state <= SHIFT; // Transition to SHIFT state
                end else begin
                    next_state <= IDLE; // Stay in IDLE state
                end
            end
            SHIFT: begin
                // Shift in 4 more bits
                // Fix 4: Check the shift_counter instead of using the $past function
                if (shift_counter == 3'd4) begin
                    next_state <= COUNTING; // Transition to COUNTING state
                end else begin
                    next_state <= SHIFT; // Stay in SHIFT state
                end
            end
            COUNTING: begin
                // Wait for counters to finish counting
                if (done_counting) begin
                    next_state <= DONE; // Transition to DONE state
                end else begin
                    next_state <= COUNTING; // Stay in COUNTING state
                end
            end
            DONE: begin
                // Wait for user acknowledgement
                if (ack) begin
                    next_state <= IDLE; // Transition to IDLE state
                end else begin
                    next_state <= DONE; // Stay in DONE state
                end
            end
        endcase
        state <= next_state;
    end
end

// Step 4: Implement the Output Logic
always @(posedge clk) begin
    // Step 4: Implement the output logic for shift_ena
    case (state)
        IDLE: begin
            // Fix 5: Reset shift_ena to 0 when not in SHIFT state
            shift_ena <= 1'b0;
        end
        SHIFT: begin
            shift_ena <= 1'b1;
        end
        COUNTING: begin
            // Fix 6: Reset shift_ena to 0 when not in SHIFT state
            shift_ena <= 1'b0;
        end
        DONE: begin
            // Fix 7: Reset shift_ena to 0 when not in SHIFT state
            shift_ena <= 1'b0;
        end
    endcase
    
    // Step 4: Implement the output logic for counting
    case (state)
        IDLE: begin
            // Fix 8: Reset counting to 0 when not in COUNTING state
            counting <= 1'b0;
        end
        SHIFT: begin
            // Fix 9: Reset counting to 0 when not in COUNTING state
            counting <= 1'b0;
        end
        COUNTING: begin
            counting <= 1'b1;
        end
        DONE: begin
            // Fix 10: Reset counting to 0 when not in COUNTING state
            counting <= 1'b0;
        end
    endcase
    
    // Step 4: Implement the output logic for done
    case (state)
        IDLE: begin
            // Fix 11: Reset done to 0 when not in DONE state
            done <= 1'b0;
        end
        SHIFT: begin
            // Fix 12: Reset done to 0 when not in DONE state
            done <= 1'b0;
        end
        COUNTING: begin
            // Fix 13: Reset done to 0 when not in DONE state
            done <= 1'b0;
        end
        DONE: begin
            done <= 1'b1;
        end
    endcase
end

endmodule