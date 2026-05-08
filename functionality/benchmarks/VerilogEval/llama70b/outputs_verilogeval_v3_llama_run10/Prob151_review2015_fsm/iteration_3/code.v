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
reg [2:0] shift_counter; // Fix 2: Use a counter to keep track of the number of clock cycles spent in the SHIFT state
reg [3:0] data_shift; // Fix 1: Use a shift register to keep track of the previous values of the data signal

// Fix 3: Update the state and output logic at the same time
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE; // Reset to IDLE state
        shift_ena <= 1'b0; // Reset shift_ena to 0
        counting <= 1'b0; // Reset counting to 0
        done <= 1'b0; // Reset done to 0
        data_shift <= 4'd0; // Reset data_shift to 0
        shift_counter <= 3'd0; // Reset shift_counter to 0
    end else begin
        // Shift in the data signal
        data_shift <= {data, data_shift[3:1]};
        
        // Increment the counter for each clock cycle in the SHIFT state
        if (state == SHIFT) begin
            shift_counter <= shift_counter + 1'd1;
        end else begin
            shift_counter <= 3'd0; // Reset the counter when not in the SHIFT state
        end
        
        // Implement the state transition logic
        case (state)
            IDLE: begin
                // Check for start sequence (1101)
                if (data_shift == 4'd13) begin
                    state <= SHIFT; // Transition to SHIFT state
                    shift_ena <= 1'b1; // Set shift_ena to 1
                end else begin
                    state <= IDLE; // Stay in IDLE state
                    shift_ena <= 1'b0; // Reset shift_ena to 0
                end
            end
            SHIFT: begin
                // Shift in 4 more bits
                if (shift_counter == 3'd4) begin
                    state <= COUNTING; // Transition to COUNTING state
                    shift_ena <= 1'b0; // Reset shift_ena to 0
                    counting <= 1'b1; // Set counting to 1
                end else begin
                    state <= SHIFT; // Stay in SHIFT state
                    shift_ena <= 1'b1; // Set shift_ena to 1
                end
            end
            COUNTING: begin
                // Wait for counters to finish counting
                if (done_counting) begin
                    state <= DONE; // Transition to DONE state
                    counting <= 1'b0; // Reset counting to 0
                    done <= 1'b1; // Set done to 1
                end else begin
                    state <= COUNTING; // Stay in COUNTING state
                    counting <= 1'b1; // Set counting to 1
                end
            end
            DONE: begin
                // Wait for user acknowledgement
                if (ack) begin
                    state <= IDLE; // Transition to IDLE state
                    done <= 1'b0; // Reset done to 0
                end else begin
                    state <= DONE; // Stay in DONE state
                    done <= 1'b1; // Set done to 1
                end
            end
        endcase
    end
end

endmodule