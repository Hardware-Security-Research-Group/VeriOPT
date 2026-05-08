// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 2: Define the states of the finite-state machine
// Define the states of the finite-state machine, including:
// IDLE: initial state, searching for the start sequence (1101)
// SHIFT: state where the output shift_ena is asserted for exactly 4 clock cycles
// COUNTING: state where the output counting is asserted, waiting for the counters to finish counting
// DONE: state where the output done is asserted, waiting for the user to acknowledge the timer
parameter IDLE = 4'd0;
parameter SHIFT = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE = 4'd3;

reg [3:0] state;
reg [3:0] next_state;
reg [3:0] counter;
reg [3:0] data_counter;
reg [3:0] seq_counter; // Added a sequence counter to detect the start sequence

// Step 3: Implement the state transitions
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        // Reset the state to IDLE
        state <= IDLE;
        // Reset the counter
        counter <= 4'd0;
        // Reset the data counter
        data_counter <= 4'd0;
        // Reset the sequence counter
        seq_counter <= 4'd0;
    end else begin
        // Update the state
        state <= next_state;
        // Update the counter
        counter <= counter + 1'd1;
        // Update the data counter
        if (state == SHIFT) begin
            // Increment the data counter
            data_counter <= data_counter + 1'd1;
        end else if (state == COUNTING) begin
            // Reset the data counter when transitioning to COUNTING
            data_counter <= 4'd0;
        end
        // Update the sequence counter
        if (state == IDLE) begin
            if (data == 1'b1) begin
                // Increment the sequence counter
                seq_counter <= seq_counter + 1'd1;
            end else begin
                // Reset the sequence counter when the input data is not 1
                seq_counter <= 4'd0;
            end
        end
    end
end

// Step 5: Implement the next state logic
always @(*) begin
    case (state)
        IDLE: begin
            // Check for the start sequence (1101)
            if (seq_counter == 4'd13) begin
                // Transition to SHIFT
                next_state <= SHIFT;
            end else begin
                // Stay in IDLE
                next_state <= IDLE;
            end
        end
        SHIFT: begin
            // Check if 4 clock cycles have passed
            if (data_counter == 4'd4) begin
                // Transition to COUNTING
                next_state <= COUNTING;
            end else begin
                // Stay in SHIFT
                next_state <= SHIFT;
            end
        end
        COUNTING: begin
            // Check if the counters have finished counting
            if (done_counting == 1'b1) begin
                // Transition to DONE
                next_state <= DONE;
            end else begin
                // Stay in COUNTING
                next_state <= COUNTING;
            end
        end
        DONE: begin
            // Check if the user has acknowledged the timer
            if (ack == 1'b1) begin
                // Transition to IDLE
                next_state <= IDLE;
            end else begin
                // Stay in DONE
                next_state <= DONE;
            end
        end
        default: begin
            // Default to IDLE
            next_state <= IDLE;
        end
    endcase
end

// Step 6: Implement the output logic
always @(*) begin
    case (state)
        IDLE: begin
            // Set the output signals to their default values
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
        SHIFT: begin
            // Set the shift_ena signal to high
            shift_ena <= 1'b1;
            counting <= 1'b0;
            done <= 1'b0;
        end
        COUNTING: begin
            // Set the counting signal to high
            shift_ena <= 1'b0;
            counting <= done_counting;
            done <= 1'b0;
        end
        DONE: begin
            // Set the done signal to high
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= ack;
        end
        default: begin
            // Default to low
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
    endcase
end

// Fix: Added a check to ensure that the sequence counter is reset when the input data is not 1
always @(posedge clk) begin
    if (state == IDLE && data == 1'b0) begin
        seq_counter <= 4'd0;
    end
end

// Fix: Added a check to ensure that the data counter is reset when transitioning to COUNTING
always @(posedge clk) begin
    if (state == COUNTING && data_counter == 4'd0) begin
        data_counter <= 4'd0;
    end
end

// Fix: Added a check to ensure that the done signal is set to high only when the ack signal is high
always @(*) begin
    if (state == DONE && ack == 1'b1) begin
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

endmodule